"""Layout check for the Max patches.

For every patcher in m4l/*.maxpat (subpatchers included) prints: objects,
comments, overlapping boxes, cords that run upward, cords that pass through
another box. With a directory argument it also draws each patcher to a PNG.

    python3 tools/patch_layout.py [out_dir]
"""
import json,sys,os,glob
out=sys.argv[1] if len(sys.argv)>1 else None
if out:
    import matplotlib; matplotlib.use("Agg")
    import matplotlib.pyplot as plt
    from matplotlib.patches import Rectangle
    os.makedirs(out,exist_ok=True)
def inter(a,b,m=0):
    return a[0]<b[0]+b[2]-m and b[0]<a[0]+a[2]-m and a[1]<b[1]+b[3]-m and b[1]<a[1]+a[3]-m
def crosses(x1,y1,x2,y2,r,n=40):
    # does the segment pass through the inside of the box (sampled)
    for k in range(1,n):
        x=x1+(x2-x1)*k/n; y=y1+(y2-y1)*k/n
        if r[0]+1<x<r[0]+r[2]-1 and r[1]+1<y<r[1]+r[3]-1: return True
    return False
def txt(boxes,i):
    return next((b.get('text') or b['maxclass'])[:24] for b in boxes if b['id']==i)
def port(r,n,k):
    # x of inlet/outlet k of n on a box: they are spread from the left edge to the right edge
    return r[0]+10 if n<=1 else r[0]+10+(r[2]-20)*k/(n-1)
def walk(p,name,rows):
    panels=[b['box'] for b in p.get('boxes',[]) if b['box'].get('maxclass')=='panel']      # section backgrounds: not objects
    boxes=[b['box'] for b in p.get('boxes',[]) if b['box'].get('maxclass')!='panel']
    lines=[l['patchline'] for l in p.get('lines',[])]
    rect={b['id']:b.get('patching_rect',[0,0,0,0]) for b in boxes}
    nin={b['id']:b.get('numinlets',1) for b in boxes}; nout={b['id']:b.get('numoutlets',1) for b in boxes}
    com=[b for b in boxes if b.get('maxclass')=='comment']
    objs=[b for b in boxes if b.get('maxclass')!='comment']
    ov=0; pairs=[]
    for i in range(len(boxes)):
        for j in range(i+1,len(boxes)):
            if inter(rect[boxes[i]['id']],rect[boxes[j]['id']],2):
                ov+=1; pairs.append((boxes[i].get('text',boxes[i]['maxclass'])[:30],boxes[j].get('text',boxes[j]['maxclass'])[:30]))
    # cords running upward (dest above source) and cords passing through a third box
    up=0; through=0; hits=[]
    for l in lines:
        s=rect.get(l['source'][0]); d=rect.get(l['destination'][0])
        if not s or not d: continue
        if d[1]<s[1]-5: up+=1
        mp=l.get('midpoints') or []
        px=[port(s,nout.get(l['source'][0],1),l['source'][1])]+mp[0::2]+[port(d,nin.get(l['destination'][0],1),l['destination'][1])]
        py=[s[1]+s[3]]+mp[1::2]+[d[1]]
        hit=None
        for b in boxes:
            if b['id'] in (l['source'][0],l['destination'][0]) or b.get('maxclass')=='comment': continue
            if any(crosses(px[k],py[k],px[k+1],py[k+1],rect[b['id']]) for k in range(len(px)-1)): hit=b; break
        if hit:
            through+=1; hits.append((txt(boxes,l['source'][0]),txt(boxes,l['destination'][0]),(hit.get('text') or hit['maxclass'])[:24]))
    rows.append((name,len(objs),len(com),ov,up,through,len(lines),pairs[:4] or hits))
    # render
    if boxes and out:
        xs=[r[0]+r[2] for r in rect.values()]; ys=[r[1]+r[3] for r in rect.values()]
        W=max(xs)+40; H=max(ys)+40
        fig=plt.figure(figsize=(max(6,W/75),max(4,H/75)),dpi=80); ax=fig.add_axes([0,0,1,1])
        for b in panels:
            r=b['patching_rect']; ax.add_patch(Rectangle((r[0],r[1]),r[2],r[3],fc=b.get('bgcolor',[.5,.5,.5,.1])[:3],alpha=0.12,ec='none'))
        for l in lines:
            s=rect.get(l['source'][0]); d=rect.get(l['destination'][0])
            if not s or not d: continue
            mp=l.get('midpoints') or []
            xs_=[port(s,nout.get(l['source'][0],1),l['source'][1])]+mp[0::2]+[port(d,nin.get(l['destination'][0],1),l['destination'][1])]; ys_=[s[1]+s[3]]+mp[1::2]+[d[1]]
            ax.plot(xs_,ys_,color='#888',lw=0.7)
        for b in boxes:
            r=rect[b['id']]; c=b.get('maxclass')=='comment'
            if not c: ax.add_patch(Rectangle((r[0],r[1]),r[2],r[3],fc='#eef',ec='#335',lw=0.8))
            ax.text(r[0]+3,r[1]+r[3]/2,(b.get('text') or b.get('maxclass'))[:60],fontsize=6.5 if not c else 7,va='center',color='#000' if not c else '#a40',clip_on=True)
        ax.set_xlim(0,W); ax.set_ylim(H,0); ax.axis('off')
        fig.savefig(os.path.join(out,name.replace('/','__').replace(' ','_')+'.png')); plt.close(fig)
    for b in boxes:
        if 'patcher' in b: walk(b['patcher'],name+'/'+b.get('text','p'),rows)
rows=[]
for f in sorted(glob.glob('m4l/*.maxpat')):
    walk(json.load(open(f))['patcher'],os.path.basename(f)[:-7],rows)
print("%-46s %4s %4s %4s %4s %4s %5s"%("patcher","objs","cmts","ovlp","up","thru","cords"))
for r in rows:
    print("%-46s %4d %4d %4d %4d %4d %5d  %s"%(r[0][:46],r[1],r[2],r[3],r[4],r[5],r[6],r[7] if r[7] else ''))
