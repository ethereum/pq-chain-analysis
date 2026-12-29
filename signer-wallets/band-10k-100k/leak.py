"""Read the digest a contract hands to ecrecover when a failed recovery is not passed on: the stand-in burns gas by one digest byte at a time."""
import sys;sys.argv=['cr','lib']
exec(open('/home/user/workspace/repo/.amp/in/orb-backup/trust/cr.py').read())
def burner(i):
    pre='36600514600957600f565b602a5f5260205ff35b';b=bytes.fromhex(pre);j=b.index(0x5b);k=b.rindex(0x5b);pre=pre.replace('600957','60%02x57'%j).replace('600f56','60%02x56'%k)
    n=len(bytes.fromhex(pre));body='5f35'+(('60%02x1a'%i) if i is not None else '505f')   # byte i of the digest, or zero
    st=n+len(bytes.fromhex(body));lp=st
    code=pre+body+'5b8015'+'61%04x57'%(lp+3+4+4+4)+'60019003'+'61%04x56'%lp+'5b5f5ffd'
    o=alias({});o[P1]['code']='0x'+code;return o
def meter(w,data):
    n=len(data);h='36600557005b'  # accept plain payments
    q=bytes.fromhex
    body=q('5f5f5f5f73')+q(QM[2:])+q('5afa')+q('60')+b'ZZ'[:1]+q('57')+q('5f5f3d5f5f3e3d5ffd')  # stop with NOMOVE when this node ignores the override
    c=q('60205f5f5f73')+q(QM[2:])+q('5afa')
    # c leaves the QM result on the stack; revert with its data when it failed
    ok=len(c)+3+7
    c+=q('60%02x57'%ok)+q('3d5f5f3e3d5ffd')+q('5b')
    tail=lambda off:q('62%06x62%06x5f39'%(n,off))+q('5a')+q('5f5f62%06x5f5f73'%n)+a_(w)+q('62989680')+q('f150')+q('5a900360005260206000f3'.replace('6000','5f'))
    off=len(c)+len(tail(0));return '0x'+(c+tail(off)+data).hex()
def digest(caller,w,data,extra):
    def g(i):
        j=raw(caller,{caller:{'code':meter(w,data)},**burner(i),**extra});return int(j['result'],16)
    z=g(None);out=[]
    for i in range(32):
        d=g(i)-z;out.append(d)
    print('base',z,out[:6]);m=[x for x in out];K=40;off=min(out);return m
if __name__=='__main__':
    w=full['b9feaf34'];amt=bal(U,w);d=a_('0x1ecc0164')+encode(['uint256','uint256','uint256','bytes'],[amt,TS+3600,987654321,mark(0)]);m=digest(X,w,d,{});h=bytes((x-2)//40 for x in m);assert all((x-2)%40==0 for x in m);print('DIGEST',h.hex());open('/tmp/w9/b9dg','w').write(h.hex())
