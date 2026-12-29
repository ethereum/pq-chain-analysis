import sys;_n=sys.argv[1:];sys.argv=['cr','lib']
exec(open('/home/user/workspace/repo/.amp/in/orb-backup/trust/cr.py').read())
CD='(bytes16,bytes16,address,uint256,(uint256,uint256),uint256)';CL='(bytes16,address,uint64,uint64,bool)'
SG=f'claim({CD},bytes,bytes,{CL},bytes32[],bool)'
print('claim selector',sel(SG))
def dist(x,h):
    w=full[x];t=rpc('eth_getTransactionByHash',[h]);print(t['input'][:10])
    if t['input'][2:10]!=sel(SG):return
    cd_,su,sp,us,pf,pu=decode([CD,'bytes','bytes',CL,'bytes32[]','bool'],a_(t['input'])[4:]);snd=t['from']
    r=keccak(b'SIGNER_ROLE');n=ec(w,'0x'+cd('getRoleMemberCount(bytes32)',['bytes32'],[r]).hex());sg='0x'+ec(w,'0x'+cd('getRoleMember(bytes32,uint256)',['bytes32','uint256'],[r,0]).hex())[-40:]
    st=ec(w,'0x'+cd('claimable(bytes16,uint64)',['bytes16','uint64'],[us[0],us[3]]).hex());print('signer',sg,'user key',us[1],'claimable',st[:80],'only sender',get(w,'isPlatformSenderOnlyMode()')[-1:],'held',bal(U,w))
    amt=int(st,16) if st[:3]!='ERR' and int(st,16) else 10**6
    nd=(cd_[0],cd_[1],X,amt,cd_[4],TS+3600);mk=lambda s:[(w,bytes.fromhex(sel(SG))+encode([CD,'bytes','bytes',CL,'bytes32[]','bool'],[nd,s[0],s[1],us,list(pf),False]))]
    for lab,al in(('both keys',[us[1],sg]),('only the user',[us[1],X]),('only the platform',[X,sg])):
        j=raw(snd,{snd:{'code':seq([(QM,b'')]+mk([mark(0),mark(1)]),(U,c('balanceOf(address)',X)))},**aliasr(al)});print(lab,json.dumps(j)[:210],flush=True)
if not _n or 'dist' in _n:
    dist('1a170e3b','0xae0c39246d8765c79a0cd64b83054c4cd1aac94b52fc3ac08627ec8c40ae7e89');dist('e44fc87c','0xd177cfe251d4df795442b1ca0f8bc38b768476b4bfbb67850ca4947f3a864e28')
if not _n or 'blue' in _n:
    w=full['00000000'];A='0x004dc6cb71104f64098fe70825516d2075cfa030';print('arbiter flag slots',[s for s in range(40) if int(rpc('eth_getStorageAt',[w,mp(A,s),hex(B)]),16)==1])
    print('last trade ran at 11956333; market open:',[rpc('eth_getStorageAt',[w,hex(s),hex(B)])[-44:] for s in range(16)])
