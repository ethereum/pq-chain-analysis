---
id: contract-ca4e5cae-rotate-signer-before-migrating
format: 2
title: Airdrop claims stop if the claim signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Claims work until the signer's account takes real code; the admin can then replace the key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xca4e5cae7a83f5dffa545a13879a2f0c4812a8bf'
  code: bytecode
  code_url: https://etherscan.io/address/0xca4e5cae7a83f5dffa545a13879a2f0c4812a8bf#code
  proxy_of: '0x928e1dc5da18b2a4acd720f60bc6a2fd086cd00a'
  copies: 1
  upgradeable: 'yes'
  admin: '0xdfb6641cfab93cf83a4dc571510c3337b2f8f8d4'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the signer with setSigner before the signer's account moves to real code.
evidence_level: executed
checks:
- id: signer
  call: '0xca4e5cae7a83f5dffa545a13879a2f0c4812a8bf'
  fn: signer()(address)
  is: '0xbca79d6039964e28a86a0313f3327c782f140b7e'
  says: the proxy's stored claim signer is 0xbCa79d60
  for:
  - evidence-1
  - what
- id: signer-code
  code: '0xbca79d6039964e28a86a0313f3327c782f140b7e'
  is: empty
  says: the signer's account has no code at the block
  for:
  - evidence-1
- id: signer-nonce
  nonce: '0xbca79d6039964e28a86a0313f3327c782f140b7e'
  is: 0
  says: the signer's account has sent no transaction
  for:
  - evidence-1
- id: paused
  call: '0xca4e5cae7a83f5dffa545a13879a2f0c4812a8bf'
  fn: paused()(bool)
  is: false
  says: the airdrop is not paused at the block
  for:
  - what
- id: token
  call: '0xca4e5cae7a83f5dffa545a13879a2f0c4812a8bf'
  fn: tokenAddress()(address)
  is: '0xc427087c9eb3c0fd8ac188457b6ec1351c7209ca'
  says: the token the airdrop pays out is 0xc427087c
  for:
  - evidence-1
  - what
- id: bal-etl
  call: '0xc427087c9eb3c0fd8ac188457b6ec1351c7209ca'
  fn: balanceOf(address)(uint256)
  args:
  - '0xca4e5cae7a83f5dffa545a13879a2f0c4812a8bf'
  is: 0
  says: the proxy holds none of its payout token
  for:
  - evidence-1
  - what
- id: bal-weth
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0xca4e5cae7a83f5dffa545a13879a2f0c4812a8bf'
  is: 0
  says: the proxy holds no WETH, the token it was initialized with
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xca4e5cae7a83f5dffa545a13879a2f0c4812a8bf'
  is: 0
  says: the proxy holds no ETH
  for:
  - notes
- id: claim-ok
  call: '0xca4e5cae7a83f5dffa545a13879a2f0c4812a8bf'
  from: '0x00000000000000000000000000000000000c1a1e'
  data: '0x6209deb400000000000000000000000000000000000000000000000000000000000003e8000000000000000000000000000000000000000000000000000000000006793200000000000000000000000000000000000000000000000000000000713fb3000000000000000000000000000000000000000000000000000000000000000080000000000000000000000000000000000000000000000000000000000000004191ac40fb36a73d398d559e98ee19cf8b64fc9a8637ca71a3f188fe15d63199417d9e972fbc59cf3775b051c41f56e7e569c8da77d64698d6ef5407452dd9f60b1b00000000000000000000000000000000000000000000000000000000000000'
  override:
    '0xca4e5cae7a83f5dffa545a13879a2f0c4812a8bf':
      stateDiff:
        '0x00000000000000000000000000000000000000000000000000000000000000c9': '0x000000000000000000000019e7e376e7c213b7e7e7e46cc70a5dd086daff2a00'
  reverts_with: Not enough tokens in contract
  says: with a test key as signer, a claim it signed passes the signature and fails only for lack of tokens
  for:
  - justification
  - what
- id: claim-real
  call: '0xca4e5cae7a83f5dffa545a13879a2f0c4812a8bf'
  from: '0x00000000000000000000000000000000000c1a1e'
  data: '0x6209deb400000000000000000000000000000000000000000000000000000000000003e8000000000000000000000000000000000000000000000000000000000006793200000000000000000000000000000000000000000000000000000000713fb3000000000000000000000000000000000000000000000000000000000000000080000000000000000000000000000000000000000000000000000000000000004191ac40fb36a73d398d559e98ee19cf8b64fc9a8637ca71a3f188fe15d63199417d9e972fbc59cf3775b051c41f56e7e569c8da77d64698d6ef5407452dd9f60b1b00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: Invalid signature
  says: the same claim against the real stored signer is refused as an invalid signature
  for:
  - what
- id: stub1271
  call: '0xca4e5cae7a83f5dffa545a13879a2f0c4812a8bf'
  from: '0x00000000000000000000000000000000000c1a1e'
  data: '0x6209deb400000000000000000000000000000000000000000000000000000000000003e8000000000000000000000000000000000000000000000000000000000006793200000000000000000000000000000000000000000000000000000000713fb3000000000000000000000000000000000000000000000000000000000000000080000000000000000000000000000000000000000000000000000000000000004191ac40fb36a73d398d559e98ee19cf8b64fc9a8637ca71a3f188fe15d63199417d9e972fbc59cf3775b051c41f56e7e569c8da77d64698d6ef5407452dd9f60b1b00000000000000000000000000000000000000000000000000000000000000'
  override:
    '0xca4e5cae7a83f5dffa545a13879a2f0c4812a8bf':
      stateDiff:
        '0x00000000000000000000000000000000000000000000000000000000000000c9': '0x0000000000000000000000000000000000000000000000000000000000515100'
    '0x0000000000000000000000000000000000005151':
      code: '0x631626ba7e60e01b60005260206000f3'
  reverts_with: Invalid signature
  says: 'a signer contract that answers ERC-1271 for every hash is never asked: the claim is refused'
  for:
  - evidence-2
  - justification
  - what
- id: no1271
  selector: '0x928e1dc5da18b2a4acd720f60bc6a2fd086cd00a'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the claim code has no ERC-1271 isValidSignature selector
  for:
  - evidence-2
  - what
- id: ecdsa-str
  bytecode: '0x928e1dc5da18b2a4acd720f60bc6a2fd086cd00a'
  has: 45434453413a20696e76616c6964207369676e6174757265
  says: the claim code carries the ECDSA library's invalid-signature error
  for:
  - what
- id: paused-claim
  call: '0xca4e5cae7a83f5dffa545a13879a2f0c4812a8bf'
  from: '0x00000000000000000000000000000000000c1a1e'
  data: '0x6209deb400000000000000000000000000000000000000000000000000000000000003e8000000000000000000000000000000000000000000000000000000000006793200000000000000000000000000000000000000000000000000000000713fb3000000000000000000000000000000000000000000000000000000000000000080000000000000000000000000000000000000000000000000000000000000004191ac40fb36a73d398d559e98ee19cf8b64fc9a8637ca71a3f188fe15d63199417d9e972fbc59cf3775b051c41f56e7e569c8da77d64698d6ef5407452dd9f60b1b00000000000000000000000000000000000000000000000000000000000000'
  override:
    '0xca4e5cae7a83f5dffa545a13879a2f0c4812a8bf':
      stateDiff:
        '0x00000000000000000000000000000000000000000000000000000000000000c9': '0x0000000000000000000000bca79d6039964e28a86a0313f3327c782f140b7e01'
  reverts_with: Airdrop is paused
  says: with the pause flag set, a claim reverts with "Airdrop is paused"
  for:
  - what
- id: admin-role
  call: '0xca4e5cae7a83f5dffa545a13879a2f0c4812a8bf'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x62e83bb5ebcda6c1b34c3ffa5cd5cd5dd21a0de0'
  is: true
  says: the deployer 0x62e83bb5 holds the default admin role
  for:
  - action
  - evidence-3
  - what
- id: admin-eoa
  code: '0x62e83bb5ebcda6c1b34c3ffa5cd5cd5dd21a0de0'
  is: empty
  says: the admin 0x62e83bb5 is an account with no code
  for:
  - notes
- id: admin-nonce
  nonce: '0x62e83bb5ebcda6c1b34c3ffa5cd5cd5dd21a0de0'
  min: 11
  says: the admin account has sent transactions, so its key is live
  for:
  - notes
- id: setsigner-admin
  call: '0xca4e5cae7a83f5dffa545a13879a2f0c4812a8bf'
  from: '0x62e83bb5ebcda6c1b34c3ffa5cd5cd5dd21a0de0'
  data: '0x6c19e78300000000000000000000000000000000000000000000000000000000000000aa'
  is: 0x
  says: the admin's setSigner call to replace the signer succeeds
  for:
  - action
  - evidence-3
  - justification
  - what
- id: setsigner-other
  call: '0xca4e5cae7a83f5dffa545a13879a2f0c4812a8bf'
  from: '0xbca79d6039964e28a86a0313f3327c782f140b7e'
  data: '0x6c19e78300000000000000000000000000000000000000000000000000000000000000aa'
  reverts_with: is missing role
  says: 'the same setSigner call from the signer itself reverts: it lacks the admin role'
  for:
  - evidence-3
  - justification
  - what
- id: setpaused-admin
  call: '0xca4e5cae7a83f5dffa545a13879a2f0c4812a8bf'
  from: '0x62e83bb5ebcda6c1b34c3ffa5cd5cd5dd21a0de0'
  data: '0x16c38b3c0000000000000000000000000000000000000000000000000000000000000001'
  is: 0x
  says: the admin's setPaused call succeeds
  for:
  - notes
- id: setpaused-other
  call: '0xca4e5cae7a83f5dffa545a13879a2f0c4812a8bf'
  from: '0xbca79d6039964e28a86a0313f3327c782f140b7e'
  data: '0x16c38b3c0000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: is missing role
  says: 'setPaused from the signer reverts: it lacks the admin role'
  for:
  - notes
- id: settoken-admin
  call: '0xca4e5cae7a83f5dffa545a13879a2f0c4812a8bf'
  from: '0x62e83bb5ebcda6c1b34c3ffa5cd5cd5dd21a0de0'
  data: '0x26a4e8d200000000000000000000000000000000000000000000000000000000000000aa'
  is: 0x
  says: the admin's setTokenAddress call succeeds
  for:
  - notes
- id: settoken-other
  call: '0xca4e5cae7a83f5dffa545a13879a2f0c4812a8bf'
  from: '0xbca79d6039964e28a86a0313f3327c782f140b7e'
  data: '0x26a4e8d200000000000000000000000000000000000000000000000000000000000000aa'
  reverts_with: is missing role
  says: 'setTokenAddress from the signer reverts: it lacks the admin role'
  for:
  - notes
- id: settoken-tx
  tx: '0xac67ae8182f79658598134bec2d7e10c30895406b43fce3d486a4f0cdef30dbc'
  to: '0xca4e5cae7a83f5dffa545a13879a2f0c4812a8bf'
  ok: true
  says: the admin's setTokenAddress transaction to the proxy succeeded
  for:
  - evidence-3
- id: proxyadmin-owner
  call: '0xdfb6641cfab93cf83a4dc571510c3337b2f8f8d4'
  fn: owner()(address)
  is: '0x62e83bb5ebcda6c1b34c3ffa5cd5cd5dd21a0de0'
  says: the ProxyAdmin is owned by the same admin 0x62e83bb5
  for:
  - notes
- id: upgrade-admin
  call: '0xdfb6641cfab93cf83a4dc571510c3337b2f8f8d4'
  from: '0x62e83bb5ebcda6c1b34c3ffa5cd5cd5dd21a0de0'
  fn: upgrade(address,address)()
  args:
  - '0xca4e5cae7a83f5dffa545a13879a2f0c4812a8bf'
  - '0x928e1dc5da18b2a4acd720f60bc6a2fd086cd00a'
  is: []
  says: the ProxyAdmin owner's upgrade call for this proxy succeeds
  for:
  - notes
- id: upgrade-other
  call: '0xdfb6641cfab93cf83a4dc571510c3337b2f8f8d4'
  from: '0xbca79d6039964e28a86a0313f3327c782f140b7e'
  fn: upgrade(address,address)()
  args:
  - '0xca4e5cae7a83f5dffa545a13879a2f0c4812a8bf'
  - '0x928e1dc5da18b2a4acd720f60bc6a2fd086cd00a'
  reverts_with: 'Ownable: caller is not the owner'
  says: the same upgrade call from another account reverts
  for:
  - notes
- id: fund
  call: '0xc427087c9eb3c0fd8ac188457b6ec1351c7209ca'
  from: '0xe4a7b7c37f354022c8f06cab5262035121734276'
  fn: transfer(address,uint256)(bool)
  args:
  - '0xca4e5cae7a83f5dffa545a13879a2f0c4812a8bf'
  - 1000
  is: true
  says: a token holder's transfer of the payout token to the proxy succeeds
  for:
  - what
- id: impl-signer
  call: '0x928e1dc5da18b2a4acd720f60bc6a2fd086cd00a'
  fn: signer()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: the implementation itself has no signer set
  for:
  - notes
- id: impl-token
  call: '0x928e1dc5da18b2a4acd720f60bc6a2fd086cd00a'
  fn: tokenAddress()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: the implementation itself has no token set
  for:
  - notes
- id: setsigner-write
  call: '0x62e83bb5ebcda6c1b34c3ffa5cd5cd5dd21a0de0'
  fn: signer()(address)
  override:
    '0x62e83bb5ebcda6c1b34c3ffa5cd5cd5dd21a0de0':
      code: '0x636c19e78360e01b6000527311111111111111111111111111111111111111116004526000600060246000600073ca4e5cae7a83f5dffa545a13879a2f0c4812a8bf5af115607b5763238ac93360e01b600052602060006004600073ca4e5cae7a83f5dffa545a13879a2f0c4812a8bf5afa15607b5760206000f35b60006000fd'
  is: '0x1111111111111111111111111111111111111111'
  says: 'helper code on the admin account sets a new signer and reads signer(): the new key is stored'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: setsigner-write-other
  call: '0xbca79d6039964e28a86a0313f3327c782f140b7e'
  fn: signer()(address)
  override:
    '0xbca79d6039964e28a86a0313f3327c782f140b7e':
      code: '0x636c19e78360e01b6000527311111111111111111111111111111111111111116004526000600060246000600073ca4e5cae7a83f5dffa545a13879a2f0c4812a8bf5af115607b5763238ac93360e01b600052602060006004600073ca4e5cae7a83f5dffa545a13879a2f0c4812a8bf5afa15607b5760206000f35b60006000fd'
  reverts: true
  says: 'the same helper on the signer''s own account reverts: only the admin role can write the signer'
  for:
  - notes
- id: claim-funded
  call: '0xca4e5cae7a83f5dffa545a13879a2f0c4812a8bf'
  from: '0x00000000000000000000000000000000000c1a1e'
  data: '0x6209deb400000000000000000000000000000000000000000000000000000000000003e8000000000000000000000000000000000000000000000000000000000006793200000000000000000000000000000000000000000000000000000000713fb3000000000000000000000000000000000000000000000000000000000000000080000000000000000000000000000000000000000000000000000000000000004191ac40fb36a73d398d559e98ee19cf8b64fc9a8637ca71a3f188fe15d63199417d9e972fbc59cf3775b051c41f56e7e569c8da77d64698d6ef5407452dd9f60b1b00000000000000000000000000000000000000000000000000000000000000'
  override:
    '0xca4e5cae7a83f5dffa545a13879a2f0c4812a8bf':
      stateDiff:
        '0x00000000000000000000000000000000000000000000000000000000000000c9': '0x000000000000000000000019e7e376e7c213b7e7e7e46cc70a5dd086daff2a00'
    '0xc427087c9eb3c0fd8ac188457b6ec1351c7209ca':
      stateDiff:
        '0x3bc551fbf185af11849901980fb7dae85370d5b95b5a1d026226ac7a1f8f3f3c': '0x00000000000000000000000000000000000000000000003635c9adc5dea00000'
  is: 0x
  says: with a test signer and the proxy given ETL, the signed claim pays out
  for:
  - what
- id: claimtoken-funded
  call: '0xca4e5cae7a83f5dffa545a13879a2f0c4812a8bf'
  from: '0x00000000000000000000000000000000000c1a1e'
  data: '0xeb4f1285000000000000000000000000c427087c9eb3c0fd8ac188457b6ec1351c7209ca00000000000000000000000000000000000000000000000000000000000003e8000000000000000000000000000000000000000000000000000000000006793200000000000000000000000000000000000000000000000000000000713fb30000000000000000000000000000000000000000000000000000000000000000a0000000000000000000000000000000000000000000000000000000000000004134b5af38fe9e90699b13d06cdc84bb5beb4bb6b0724d320221d5e6e57b2f058e6389c7672c75391a3a7bd7f435f594c97de3b4a59fec50ce98f70454e540418b1c00000000000000000000000000000000000000000000000000000000000000'
  override:
    '0xca4e5cae7a83f5dffa545a13879a2f0c4812a8bf':
      stateDiff:
        '0x00000000000000000000000000000000000000000000000000000000000000c9': '0x00000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf00'
    '0xc427087c9eb3c0fd8ac188457b6ec1351c7209ca':
      stateDiff:
        '0x3bc551fbf185af11849901980fb7dae85370d5b95b5a1d026226ac7a1f8f3f3c': '0x00000000000000000000000000000000000000000000003635c9adc5dea00000'
  is: 0x
  says: a second signed function 0xeb4f1285(token,amount,nonce,deadline,sig) pays the caller the token the signed
    message names (here ETL)
  for:
  - what
- id: claimtoken-real
  call: '0xca4e5cae7a83f5dffa545a13879a2f0c4812a8bf'
  from: '0x00000000000000000000000000000000000c1a1e'
  data: '0xeb4f1285000000000000000000000000c427087c9eb3c0fd8ac188457b6ec1351c7209ca00000000000000000000000000000000000000000000000000000000000003e8000000000000000000000000000000000000000000000000000000000006793200000000000000000000000000000000000000000000000000000000713fb30000000000000000000000000000000000000000000000000000000000000000a0000000000000000000000000000000000000000000000000000000000000004134b5af38fe9e90699b13d06cdc84bb5beb4bb6b0724d320221d5e6e57b2f058e6389c7672c75391a3a7bd7f435f594c97de3b4a59fec50ce98f70454e540418b1c00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: Invalid signature
  says: the second path checks the same stored signer
  for:
  - what
- id: claimtoken-1271
  call: '0xca4e5cae7a83f5dffa545a13879a2f0c4812a8bf'
  from: '0x00000000000000000000000000000000000c1a1e'
  data: '0xeb4f1285000000000000000000000000c427087c9eb3c0fd8ac188457b6ec1351c7209ca00000000000000000000000000000000000000000000000000000000000003e8000000000000000000000000000000000000000000000000000000000006793200000000000000000000000000000000000000000000000000000000713fb30000000000000000000000000000000000000000000000000000000000000000a0000000000000000000000000000000000000000000000000000000000000004134b5af38fe9e90699b13d06cdc84bb5beb4bb6b0724d320221d5e6e57b2f058e6389c7672c75391a3a7bd7f435f594c97de3b4a59fec50ce98f70454e540418b1c00000000000000000000000000000000000000000000000000000000000000'
  override:
    '0xca4e5cae7a83f5dffa545a13879a2f0c4812a8bf':
      stateDiff:
        '0x00000000000000000000000000000000000000000000000000000000000000c9': '0x0000000000000000000000000000000000000000000000000000000000515100'
    '0xc427087c9eb3c0fd8ac188457b6ec1351c7209ca':
      stateDiff:
        '0x3bc551fbf185af11849901980fb7dae85370d5b95b5a1d026226ac7a1f8f3f3c': '0x00000000000000000000000000000000000000000000003635c9adc5dea00000'
    '0x0000000000000000000000000000000000005151':
      code: '0x631626ba7e60e01b60005260206000f3'
  reverts_with: Invalid signature
  says: the second path also ignores ERC-1271
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-ca4e5cae, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-1: a second signed function 0xeb4f1285(token,amount,nonce,deadline,sig) pays the caller
    any token the signer names; the card should mention both claim paths, not only ''its token''.; what-3: dormancy
    should say it holds no ETH, no ETL and no priced token, so both claim paths are dormant until anyone sends it
    a token (or the admin points it at one it holds); only priced tokens were read. (the card was edited after this
    answer)'
- who: reader-113, the reader who settled the row (also its author)
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: PQ-17 notice; refuter''s two objections applied (second payout function named, dormancy reworded)'
- who: "reader-113"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claim-real/stub1271 show both signed paths check the stored ECDSA signer and ignore ERC-1271; setsigner-admin/-write show the admin can replace it; paused false, ETL balance 0 read"
  claims: "cca70bbddee8ade022a4e1fd2eb2498d92c3279e167b58456867f67664cbd9cb"
related: []
---

## What happens

This airdrop pays callers its token, or any token a signed claim names, when a stored key signs it with ECDSA. If that key's account takes real code, claims fail until the admin replaces it with setSigner. It holds none of its token today; claims pay out once anyone funds it.

## Evidence

- The [proxy](https://etherscan.io/address/0xca4e5cae7a83f5dffa545a13879a2f0c4812a8bf) trusts signer 0xbCa79d60, an account with no code and no transactions, and holds none of its token.
- With the key set to a contract that answers ERC-1271, a [claim](https://etherscan.io/address/0x928e1dc5da18b2a4acd720f60bc6a2fd086cd00a#code) still reverts with "Invalid signature".
- Admin 0x62e83bb5 [set the token](https://etherscan.io/tx/0xac67ae8182f79658598134bec2d7e10c30895406b43fce3d486a4f0cdef30dbc); its setSigner call succeeds and the signer's own reverts.

## Reviewer notes

### Mechanism

The claim function (selector 0x6209deb4) checks the pause flag, then recovers an Ethereum signed message with ECDSA and compares it with the stored signer, then checks the token balance. With the signer slot replaced by a test key, a claim that key signed passes the signature and stops at "Not enough tokens in contract"; the same call against the real slot reverts with "Invalid signature". The deployer EOA 0x62e83bb5 holds the default admin role: setSigner, setPaused and setTokenAddress succeed from it and revert for the signer. It also owns the ProxyAdmin, whose upgrade call succeeds from it and reverts for another account.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271: with the stored key set to a contract that returns the ERC-1271 magic value, a claim reverts with "Invalid signature", and the implementation has no isValidSignature(bytes32,bytes) selector.
- Ruled out: A closed path: the contract is not paused, a token holder's transfer to it succeeds, and the admin can repoint the token with setTokenAddress.
- Ruled out: The 2,300-gas ETH exit rule: the proxy holds 0 ETH.
- Ruled out: Filing the implementation: 0x928e1dc5 has no signer and no token set; this proxy is the initialized copy.
- Ruled out: A second signed function, 0xeb4f1285(token, amount, nonce, deadline, sig), pays the caller any token the same signer names; it also ignores ERC-1271.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
