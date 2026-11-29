"""python3 flat.py <a.maxpat> <b.maxpat>: do the two top-level patchers behave the same once [p name]
boxes are opened out? Compares objects, every connection (through inlets and outlets), and the
firing order of every message fan-out (right to left, then bottom to top)."""
import json,sys
def flat(pt,prefix=''):
    by={b['box']['id']:b['box'] for b in pt['boxes']}
    objs={}; edges={}          # edges[(src,outlet)] = ordered list of (dst,inlet); ids are prefixed
    for i,b in by.items():
        if b['maxclass'] in('panel',): continue
        objs[prefix+i]=b
    for l in pt['lines']:
        p=l['patchline']; edges.setdefault((prefix+p['source'][0],p['source'][1]),[]).append((prefix+p['destination'][0],p['destination'][1]))
    for k in edges: edges[k].sort(key=lambda d:(-objs[d[0]]['patching_rect'][0],-objs[d[0]]['patching_rect'][1]))
    subs={}
    for i,b in by.items():
        if 'patcher' in b and b.get('text','').startswith('p ') :
            o,e=flat(b['patcher'],prefix+i+'/')
            ins=sorted([k for k,v in o.items() if v['maxclass']=='inlet' and k.count('/')==(prefix+i+'/').count('/')],key=lambda k:o[k]['patching_rect'][0])
            outs=sorted([k for k,v in o.items() if v['maxclass']=='outlet' and k.count('/')==(prefix+i+'/').count('/')],key=lambda k:o[k]['patching_rect'][0])
            subs[prefix+i]=(ins,outs); objs.update(o); edges.update(e)
    return objs,edges,subs if prefix=='' else None
def resolve(pt):
    objs,edges,_=flat3(pt)
    return objs,edges
def flat3(pt):
    # full recursive flatten with proxy elimination
    objs={}; edges={}; subs={}
    def walk(pt,prefix):
        by={b['box']['id']:b['box'] for b in pt['boxes']}
        for i,b in by.items():
            if b['maxclass']!='panel': objs[prefix+i]=b
        loc={}
        for l in pt['lines']:
            p=l['patchline']; loc.setdefault((prefix+p['source'][0],p['source'][1]),[]).append((prefix+p['destination'][0],p['destination'][1]))
        for k in loc: loc[k].sort(key=lambda d:(-objs[d[0]]['patching_rect'][0],-objs[d[0]]['patching_rect'][1]))
        edges.update(loc)
        for i,b in by.items():
            if 'patcher' in b and b.get('text','').startswith('p '):
                walk(b['patcher'],prefix+i+'/')
                inner=b['patcher']['boxes']
                ins=sorted([x['box'] for x in inner if x['box']['maxclass']=='inlet'],key=lambda x:x['patching_rect'][0])
                outs=sorted([x['box'] for x in inner if x['box']['maxclass']=='outlet'],key=lambda x:x['patching_rect'][0])
                subs[prefix+i]=([prefix+i+'/'+x['id'] for x in ins],[prefix+i+'/'+x['id'] for x in outs])
    walk(pt,'')
    def targets(d):
        # follow a destination through subpatcher inlets / outlets to real objects, keeping order
        o,inl=d; b=objs[o]
        if o in subs:
            out=[]
            for t in edges.get((subs[o][0][inl],0),[]): out+=targets(t)
            return out
        if b['maxclass']=='outlet' and '/' in o:
            parent=o.rsplit('/',1)[0]; k=subs[parent][1].index(o); out=[]
            for t in edges.get((parent,k),[]): out+=targets(t)
            return out
        return [d]
    real={}
    for (s,k),ds in edges.items():
        b=objs[s]
        if s in subs or (b['maxclass']=='inlet' and '/' in s): continue
        out=[]
        for d in ds: out+=targets(d)
        real[(s,k)]=out
    return objs,real,subs
def canon(pt):
    objs,real,subs=flat3(pt)
    name=lambda o:(objs[o]['maxclass'],objs[o].get('text','') if objs[o]['maxclass']!='comment' else '',objs[o].get('varname',''))
    proxies=set(subs)|{o for o in objs if '/' in o and objs[o]['maxclass'] in('inlet','outlet') and o.rsplit('/',1)[0] in subs}
    things=sorted(name(o) for o in objs if o not in proxies and (objs[o]['maxclass']!='comment' or any(o==d[0] for ds in real.values() for d in ds)))
    cords=[]
    for (s,k),ds in real.items():
        ot=objs[s].get('outlettype') or []
        sig=k<len(ot) and 'signal' in ot[k]
        seq=[(name(d[0]),d[1]) for d in ds]
        cords.append((name(s),k,sorted(seq) if sig else seq))
    return things,sorted(cords,key=lambda c:json.dumps(c))
if __name__=='__main__':
    a,b=[canon(json.load(open(f))['patcher']) for f in sys.argv[1:3]]
    print('objects same:',a[0]==b[0],'| connections and firing order same:',a[1]==b[1])
    if a[0]!=b[0]:
        print(' only in a:',[x for x in a[0] if x not in b[0]][:6]); print(' only in b:',[x for x in b[0] if x not in a[0]][:6])
    if a[1]!=b[1]:
        for x in a[1]:
            if x not in b[1]: print(' a:',json.dumps(x)[:260])
        for x in b[1]:
            if x not in a[1]: print(' b:',json.dumps(x)[:260])
