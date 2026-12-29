from cards import *
import re,yaml
exec(open('./sch7.py').read().split("def q(")[0].split("rv=lambda")[0]) if 0 else None
Z='0x00000000';z4=b'\0'*4;N='0x'+'cd'*20;R='0x'+'ab'*20
U='0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48';ST='0xae7ab96520de3a18e5e111b5eaab095312d7fe84'
b=lambda t,a:int(ec(t,'0x'+cd('balanceOf(address)',['address'],[a]).hex()),16)
fin=lambda t,a:(t,cd('balanceOf(address)',['address'],[a]))
src=open('./sch7.py').read();exec('def q('+src.split('def q(')[1].split('def cut')[0])
D='/home/user/w6115/triage/'
def load(f):
    t=open(D+f).read();d=yaml.safe_load(t.split('---')[1]);return t,{c['id']:c for c in d['checks']}
def put(f,t,new,hist):
    t=t.replace('sources:\n- who: "parithosh',''.join(new)+'sources:\n- who: "parithosh',1);assert ''.join(new) in t
    t=t.rstrip('\n')+'\n- 2026-12-29: '+hist+'\n';open(D+f,'w').write(t)
rep=lambda t,a,c:(t.replace(a,c,1) if a in t else 1/0)
HO=cd('transferOwnership(address)',['address'],[N])
def ac7():
    f='contract-0ac7b114-owner-key.md';t,ck=load(f);v='0x0ac7b11449e3ffc2137dccb8371ebcee275e3aaf';o='0x9309cd182b375b60807477e73316f1798ee57def';inv='0xb7686dde15bcd9a554786a19e1708175fdc15d7c'
    m=ck['held']['is'];W_=cd('withdraw(address,address,uint256)',['address','address','uint256'],[R,ST,m])
    ov={o:{'code':seq([(v,HO)],(v,cd('owner()',[],[])))},inv:{'code':seq([(o,z4),(v,W_)],fin(ST,R))}}
    r=ec(inv,Z,ov);print(r,m);assert abs(int(r,16)-m)<=2
    new=[q('out',call=inv,data=Z,override=ov,**{'is':r},says="after the owner hands ownership over, the depositor still withdraws all the stETH by a direct call",**{'for':['evidence-3','justification','whose','notes']}),
      q('out-owner',call=v,data='0x'+W_.hex(),reverts='true',says="the owner can't withdraw it",**{'from':o,'for':['whose','notes']}),
      q('deposit-other',call=v,data='0x'+cd('deposit(address,uint256)',['address','uint256'],[U,1]).hex(),reverts_with='0x'+sel('x()') if 0 else None,says='',**{'for':[]}) if 0 else '',
      q('depositor',storage=v,slot='0x3' if 0 else '0x3',**{'is':'0x'+inv[2:].rjust(64,'0')},says="the one account that deposits and withdraws",**{'for':['whose','notes']}),
      q('depositor-code',code=inv,**{'is':'empty'},says="that account is a plain key",**{'for':['notes']})]
    assert rpc('eth_getStorageAt',[v,'0x3',hex(B)])=='0x'+inv[2:].rjust(64,'0')
    t=rep(t,'  whose:\n','  whose: users\n')
    t=re.sub(r"### Questions\n\n[^\n]*\n\n",'',t,1)
    t=re.sub(r"\nThe \[owner\]|\n- The \[owner\][^\n]*",lambda _:"\n- The [owner](https://etherscan.io/address/%s) is a plain key and can hand ownership to a contract; [the depositor](https://etherscan.io/address/%s) still withdraws all the stETH by a direct call after that."%(o,inv),t,1)
    t=rep(t,"Handing ownership to a contract closes the route at once, one known operator changing a setting: LOW.","Handing ownership to a contract closes the route at once, one known operator changing a setting. The money stays reachable: the account in slot 3 withdraws tokens and ETH by direct calls, which don't depend on the owner (check out): LOW.")
    t=rep(t,'- The rating follows the split proposed to the census on #209 on 2026-12-29.\n',"- whose: one account, not the owner, withdraws everything; the owner is refused.\n")
    put(f,t,new,"the census's point on #6511, checked here too: ran the withdrawal after the hand-over; LOW holds.")
def c09():
    f='contract-0c0988e8-owner-key.md';t,ck=load(f);v='0x0c0988e882ceffff0f8da4a645759265d2ca51a5';o='0x157875c30f83729ce9c1e7a1568ec00250237862'
    from eth_abi import decode
    L=decode(['address[]','bool[]'],bytes.fromhex(rpc('eth_getTransactionByHash',['0xa90e4ab0d6afe3d9aeb753ad0fd9bc33aa6a91c328f2dfb7b811186dab6d119f'])['input'][10:]))[0]
    code=[c['code'] for c in ck['taken']['override'].values() if 'code' in c][0];x=bytes.fromhex(code[code.index('cf092995'):code.rindex('70a08231')]);atk='0x'+code[-40:]
    TK='0x8ae9809fc61b3260a133cf9a45a61ad01cf0e91a';m=ck['held']['is'];amt='0x'+hex(m)[2:].rjust(64,'0')
    lst=lambda a,k:(v,bytes.fromhex('e4fb7ae7')+encode(['address[]','bool[]'],[a,k]))
    take=(U,x);W_=bytes.fromhex('9d3e5872')+encode(['address[]','address','uint256[]'],[[U],R,[m]])
    ov={o:{'code':seq([lst([TK],[True]),take],fin(U,atk))}};r=ec(o,Z,ov);print('list signs',r,m);assert int(r,16)-b(U,atk)==m
    new=[q('list-signs',call=o,data=Z,override=ov,**{'is':r},says="an account the owner puts on the list also signs all the USDC away",**{'for':['what','evidence-3','justification']})]
    ov={o:{'code':seq([lst([TK],[True]),lst(list(L)+[TK],[False]*(len(L)+1)),take],fin(U,atk))}};r=ec(o,Z,ov);print(r[:90]);assert r[:3]=='ERR'
    new.append(q('list-cleared',call=o,data=Z,override=ov,reverts='true',says="once the owner clears the list, that account's signature is refused",**{'for':['evidence-3','justification','action']}))
    new.append(q('list-tx',tx='0xa90e4ab0d6afe3d9aeb753ad0fd9bc33aa6a91c328f2dfb7b811186dab6d119f',to=v,ok='true',says="the owner's last list change; it puts 15 accounts on the list",**{'for':['evidence-3','notes']}).replace('ok: "true"','ok: true'))
    ov={o:{'code':seq([lst(list(L),[False]*len(L)),(v,HO),(N,z4)],fin(U,R))},N:{'code':seq([(v,cd('acceptOwnership()',[],[])),(v,W_)],fin(U,R))}};r=ec(o,Z,ov);print('out',r);assert r==amt
    new.append(q('out',call=o,data=Z,override=ov,**{'is':r},says="the owner clears the list and hands over to a contract, which accepts and withdraws all the USDC",**{'for':['evidence-3','justification','action','whose']}))
    new.append(q('out-other',call=v,data='0x'+W_.hex(),reverts='true',says="anyone else is refused that withdrawal",**{'from':'0x000000000000000000000000000000000000dEaD','for':['whose','notes']}))
    t=rep(t,'  whose:\n','  whose: operator\n');t=re.sub(r"### Questions\n\n[^\n]*\n\n",'',t,1)
    ju="A forged key signs the USDC away; the owner can clear the signer list and hand over to a contract, which ends it.";ac="Clear the signer list, then hand ownership to a contract account that checks post-quantum signatures.";assert len(ju)<=120 and len(ac)<=140,len(ju)
    t=re.sub(r'\njustification: .*','\njustification: "%s"'%ju,t,1);t=re.sub(r'\naction: .*','\naction: "%s"'%ac,t,1)
    t=rep(t,"It says yes when ECDSA recovers its owner. A quantum attacker who recovers the owner's key signs","It says yes when ECDSA recovers its owner or an account on its signer list. A quantum attacker who recovers one of these keys signs")
    t=rep(t,"recovers the signer with ecrecover and accepts the owner.","recovers the signer with ecrecover and accepts the owner or a listed account.")
    t=re.sub(r"\n- The \[owner\][^\n]*",lambda _:"\n- The [owner](https://etherscan.io/address/%s) can clear [the 15 listed signers](https://etherscan.io/tx/0xa90e4ab0d6afe3d9aeb753ad0fd9bc33aa6a91c328f2dfb7b811186dab6d119f) and hand over to a contract, which then withdraws all the USDC."%o,t,1)
    t=re.sub(r"The code before the last upgrade also accepted[^\n]*",lambda _:"The owner's list of signers counts too: 15 accounts at the last change. So handing over ownership isn't enough by itself. The owner clears the list, a contract accepts the ownership, and it withdraws every token by a direct call (check out). One known operator changes settings and the money stays reachable: LOW.",t,1)
    t=rep(t,'- The rating follows the split proposed to the census on #209 on 2026-12-29.\n',"- whose: only the owner can withdraw the tokens.\n")
    put(f,t,new,"the census's point on #6511, checked here too: found that 15 listed accounts also sign; clearing the list, the hand-over and the withdrawal run; LOW holds.")
def o2():
    f='o2settler-00000000-solver-key.md';t,ck=load(f);v='0x00000000046534fc66d46673efd54583bf8f38cd';o='0x8306c4fdf54e2e0099316f9d93469a1a5f8ca2b0';m=ck['held']['is']
    th=int(ec(o,'0x'+sel('getThreshold()')),16);from eth_abi import decode;ow=decode(['address[]'],bytes.fromhex(ec(o,'0x'+sel('getOwners()'))[2:]))[0];print('safe',th,ow,[rpc('eth_getCode',[a,hex(B)])[:10] for a in ow],[int(rpc('eth_getTransactionCount',[a,hex(B)]),16) for a in ow],'safe nonce',ec(o,'0x'+sel('nonce()')))
    ov={o:{'code':seq([(v,cd('removeSolver(address)',['address'],['0x705b622f58d542c0a67c89559a318eb54debe342'])),(v,cd('withdrawErc20(address,address,uint256)',['address','address','uint256'],[U,R,m]))],fin(U,R))}};r=ec(o,Z,ov);assert int(r,16)==m
    new=[q('out',call=o,data=Z,override=ov,**{'is':r},says="the admin Safe takes the solver off, then withdraws all the USDC by a direct call",**{'for':['evidence-3','justification','whose','notes']}),
     q('safe-threshold',call=o,fn='getThreshold()(uint256)',**{'is':th},says="the Safe needs this many of its owners",**{'for':['notes','action']}),
     q('safe-owners',call=o,fn='getOwners()(address[])',**{'is':'XX'},says="the Safe's owners",**{'for':['notes','action']}).replace('  is: XX\n','  is: ['+', '.join('"%s"'%a for a in ow)+']\n')]
    t=re.sub(r"lets the \[admin Safe\]\(([^)]*)\) take a solver off; anyone else is refused\.",lambda k:"lets the [admin Safe](%s) take a solver off; the Safe then still withdraws all the USDC by a direct call."%k[1],t,1)
    t=rep(t,"Removing the solver stops the signatures at once, one known operator changing a setting: LOW.","The settler has one solver. Removing it stops the signatures at once, one known operator changing a setting. The admin Safe (%d of %d) then still withdraws the tokens directly (check out): LOW."%(th,len(ow)))
    t=rep(t,'- The rating follows the split proposed to the census on #209 on 2026-12-29.\n','')
    put(f,t,new,"the census's point on #6511, checked here too: ran the withdrawal after the solver is removed; LOW holds.")
def margin():
    f='marginvault-b49781e8-owner-key.md';t,ck=load(f);v='0xb49781e8c39c75f413c1178f395bf68b0bee8d00';A='0x00000000efe302beaa2b3e6e1b18d08d69a9012a';d='0xf90f803e3ee13e6ed5d22655d98193bafb1b8355';OW='0x07af1c39ced2c2d47b5ac12fa5c98d10ae556218'
    s=int(ec(v,'0x'+cd('balanceOf(address,uint256)',['address','uint256'],[d,int(A,16)]).hex()),16);W_=cd('withdraw(address,uint256)',['address','uint256'],[A,s])
    ov={OW:{'code':seq([(v,cd('transferOwnership(address)',['address'],['0xca11bde05977b3631167028862be2a173976ca11']))],(v,cd('owner()',[],[])))},d:{'code':seq([(OW,z4),(v,W_)],fin(A,d))}}
    r=ec(d,Z,ov);print('margin',r)
    new=[q('withdraw',source=v,file='Vault.sol',lines='[37, 46]',has='_burn(msg.sender, id, shares);',says="anyone with shares withdraws their tokens; nothing asks the owner or a signature",**{'for':['whose','justification','notes']}).replace('"[37, 46]"','[37, 46]'),
     q('shares',call=v,fn='balanceOf(address,uint256)(uint256)',args='ARG',**{'is':s},says="the largest depositor's shares of the AUSD",**{'for':['whose','notes']}).replace('args: "ARG"','args: ["%s", "%d"]'%(d,int(A,16))),
     q('out',call=d,data=Z,override=ov,**{'is':r},says="after the owner hands ownership to a contract, that depositor still withdraws all its AUSD",**{'for':['evidence-3','justification','notes']})]
    t=re.sub(r"\n- The \[owner\][^\n]*",lambda _:"\n- The [owner](https://etherscan.io/address/%s) is a plain key and can hand ownership to a contract; [a depositor](https://etherscan.io/address/%s) still withdraws all its AUSD after that."%(OW,d),t,1)
    t=rep(t,"Depositors withdraw by direct calls and don't depend on it.","Depositors withdraw by direct calls (Vault.sol 37) and don't depend on it: the run hands ownership over and then withdraws one depositor's whole share.")
    t=rep(t,'- The rating follows the split proposed to the census on #209 on 2026-12-29.\n','')
    put(f,t,new,"the census's point on #6511: added the withdraw function and a depositor's withdrawal after the hand-over; LOW holds.")
import sys
for a in sys.argv[1:]:globals()[a]()
