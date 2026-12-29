import sys;_n=sys.argv[1:];sys.argv=['cr','lib']
exec(open('/home/user/workspace/repo/.amp/in/orb-backup/trust/cr.py').read())
def runw(x,t,f,s0,args,forms,own):
    w=full[x];amt=bal(t,w);sq=int(get(w,'getNextSequenceId()'),16);d=tr(t,amt)
    for lab,h0 in forms(w,amt,sq,d):
        for h in (h0,ms(h0)):
            z=crun(lab,x,t,s0,lambda s:[(w,f(amt,sq,d,s[0]))],KEY[:1],MP(x,0),X,dg=[h])
            if z['amt']:
                # the caller's own signature must not count as the second one
                ov={s0:{'code':seq([(w,f(amt,sq,d,sign(KEY[0],h)))],(t,c('balanceOf(address)',X)))}}
                cal=addr(KEY[0]);o2={cal:{'code':seq([(w,f(amt,sq,d,sign(KEY[0],h)))],(t,c('balanceOf(address)',X)))},**MP(x,0)([cal])};print('one key calls and signs:',_ec(cal,'0x00000000',o2)[:90])
                o3={X:{'code':seq([(w,f(amt,sq,d,sign(KEY[0],h)))],(t,c('balanceOf(address)',X)))},**MP(x,0)([cal])};print('a stranger calls:',_ec(X,'0x00000000',o3)[:90]);return
E_=TS+3600
runw('78b3b8ae',UT,lambda amt,sq,d,s:a_('0x39125215')+encode(['address','uint256','bytes','uint256','uint256','bytes'],[UT,0,d,E_,sq,s]),'0xb59bff945a74a427c74fb27ae423fcf81da27c24',None,
  lambda w,amt,sq,d:[('ETHER',keccak(b'ETHER'+a_(UT)+W(0)+d+W(E_)+W(sq)))],None)
w=full['1c702ed6'];amt=bal(U,w);sq=int(get(w,'getNextSequenceId()'),16);d=tr(U,amt);s0='0x7e1ea6b5c8cebb536f3b74eaeaa6bc9e821d4b44';s1='0x4a63bb4b10bff8a845192dc46c24e2e8dd312b97'
mk=lambda s:[(w,a_('0x39125215')+encode(['address','uint256','bytes','uint256','uint256','bytes'],[U,0,d,E_,sq,s[0]]))]
fin=(U,c('balanceOf(address)',X))
j=raw(s0,{s0:{'code':seq([(QM,b'')]+mk([mark(0)]),fin)},**probe_mock([])});print('digest probe',json.dumps(j)[:200])
j=raw(s0,{s0:{'code':seq([(QM,b'')]+mk([mark(0)]),fin)},**aliasr([s1])});print('second signer signs',json.dumps(j)[:200])
j=raw(s0,{s0:{'code':seq([(QM,b'')]+mk([mark(0)]),fin)},**aliasr([s0])});print('caller signs too',json.dumps(j)[:200])
j=raw(X,{X:{'code':seq([(QM,b'')]+mk([mark(0)]),fin)},**aliasr([s1])});print('stranger calls',json.dumps(j)[:200])
