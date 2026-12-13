---
id: contract-95bb79fd-rotate-signer-before-migrating
format: 2
title: Voucher mints stop if the backend signer's account moves to real code
status: candidate
severity: INFORMATIONAL
justification: Works until the backend key's account moves to real code; the admin role holder can replace that
  key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x95bb79fde8052f936b105014f2e36e8ffb86897f'
  code: bytecode
  code_url: https://etherscan.io/address/0x95bb79fde8052f936b105014f2e36e8ffb86897f#code
  proxy_of: '0x2e57f30fbf31aef25ad00b58942b3d7cdeba29f2'
  copies: 1
  upgradeable: 'yes'
value:
  usd: 3
  whose: operator
  basis: held
activity: {}
impact: liveness
action: Replace the backend signer with updateAdmin before moving that key's account to real code.
evidence_level: bytecode
checks:
- id: mint-sel
  selector: '0x2e57f30fbf31aef25ad00b58942b3d7cdeba29f2'
  fn: mintPIDVoucher(address,string,bytes)
  says: the implementation has the mintPIDVoucher function
  for:
  - what
- id: mint-refused
  call: '0x95bb79fde8052f936b105014f2e36e8ffb86897f'
  data: '0x24e117c7000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec7000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000a0000000000000000000000000000000000000000000000000000000000000000a3132333435363738393000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004143570731e0f9a639291f9a156d8e1399109df78824e8e560ced0e73de1beef732f943b789189f6c2d79eaee15bf5a832bb7ac53da4cf0a71442a2c8ec376251f1c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x00000000000000000000000000000000000000bb'
  reverts_with: backend sign failed
  says: a mint with a well-formed ECDSA signature of another key is refused as not signed by the backend
  for:
  - evidence-1
  - justification
  - what
- id: admin-key
  call: '0x95bb79fde8052f936b105014f2e36e8ffb86897f'
  fn: admin()(address)
  is: '0x41aa5d7a43e634c372ca1eac9f0b3ce391f2b559'
  says: the stored backend key at the block
  for:
  - evidence-1
  - justification
  - what
- id: admin-slot
  storage: '0x95bb79fde8052f936b105014f2e36e8ffb86897f'
  slot: '0x1f8'
  is: '0x41aa5d7a43e634c372ca1eac9f0b3ce391f2b559'
  says: the backend key sits in a storage slot, which updateAdmin writes
  for:
  - what
- id: update-sel
  selector: '0x2e57f30fbf31aef25ad00b58942b3d7cdeba29f2'
  fn: updateAdmin(address)
  says: the implementation has updateAdmin
  for:
  - what
- id: update-ok
  call: '0x95bb79fde8052f936b105014f2e36e8ffb86897f'
  data: '0xe2f273bd00000000000000000000000000000000000000000000000000000000000000cc'
  from: '0xd454fd880846204d608b4b3175a380fb1e50368f'
  is: 0x
  says: the admin role holder can call updateAdmin at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: update-refused
  call: '0x95bb79fde8052f936b105014f2e36e8ffb86897f'
  data: '0xe2f273bd00000000000000000000000000000000000000000000000000000000000000cc'
  from: '0x41aa5d7a43e634c372ca1eac9f0b3ce391f2b559'
  reverts_with: is missing role 0xa49807205ce4d355092ef5a8a18f56e8913cf4a201fbe287825b095693c21775
  says: updateAdmin needs ADMIN_ROLE, which the backend key does not hold
  for:
  - evidence-2
  - what
- id: role-admin
  call: '0x95bb79fde8052f936b105014f2e36e8ffb86897f'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xa49807205ce4d355092ef5a8a18f56e8913cf4a201fbe287825b095693c21775'
  - '0xd454fd880846204d608b4b3175a380fb1e50368f'
  is: true
  says: 0xd454…368f holds ADMIN_ROLE
  for:
  - action
  - evidence-2
  - justification
  - what
- id: holder-eoa
  nonce: '0xd454fd880846204d608b4b3175a380fb1e50368f'
  is: 7
  says: the role holder has sent 7 transactions
  for:
  - evidence-2
- id: usdt-held
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x95bb79fde8052f936b105014f2e36e8ffb86897f'
  is: 3000000
  says: the contract holds 3 USDT
  for:
  - whose
- id: withdraw-ok
  call: '0x95bb79fde8052f936b105014f2e36e8ffb86897f'
  data: '0xf940e385000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec700000000000000000000000000000000000000000000000000000000000000cc'
  from: '0xd454fd880846204d608b4b3175a380fb1e50368f'
  is: 0x
  says: withdraw(USDT, an address) called by the admin role holder succeeds at the block
  for:
  - whose
- id: admin-code
  code: '0x41aa5d7a43e634c372ca1eac9f0b3ce391f2b559'
  is: empty
  says: the backend key's account has no code at the block, so its signatures count today
  for:
  - justification
  - what
- id: admin-nonce
  nonce: '0x41aa5d7a43e634c372ca1eac9f0b3ce391f2b559'
  is: 0
  says: the backend key has sent no transaction; it signs off chain
  for:
  - what
- id: not-paused
  call: '0x95bb79fde8052f936b105014f2e36e8ffb86897f'
  fn: paused()(bool)
  is: false
  says: the contract is not paused
  for:
  - what
- id: supply
  call: '0x95bb79fde8052f936b105014f2e36e8ffb86897f'
  fn: totalSupply()(uint256)
  is: 3
  says: 3 vouchers exist at the block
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
- who: r-95bb79fd, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-51, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kept as the author wrote it. The voucher NFT proxy 0x95bb79fd over unverified implementation 0x2e57f30f
    (added as a row in this lane) mints only when the recovered ECDSA signer equals the backend key admin() 0x41aa..b559
    (no code), with no ERC-1271 or code-size branch and all gas forwarded; the ADMIN_ROLE holder 0xd454..368f, a
    live EOA found from the deployment''s RoleGranted logs, can replace it with updateAdmin: PQ-17 migration notice,
    INFORMATIONAL. Minters pay at mint time, so no one holds a paid-for signature. It holds 3 USDT the operator
    can withdraw. The offerer''s own signature in offer() is added as a separate row by reader-51. Bytecode evidence
    only, so it stays a candidate. The refuter agreed with no objections. No corrections by the reader.'
- who: "reader-51"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Node checks settle it: mint reverts 'backend sign failed' for another key's signature, admin() is the stored key, and the ADMIN_ROLE holder's updateAdmin succeeds while the key's own fails"
  claims: "601f21c27ae912dbb129e0a8bbf03a0fd8a20b84646cd294b6b73f60499e1df1"
related: []
---

## What happens

This voucher NFT mints a voucher for a caller who brings an ECDSA signature from its stored backend key. If that key's account takes real code, mints fail until the admin role holder installs a new key; an EIP-7702 delegation keeps working.

## Evidence

- The [contract code](https://etherscan.io/address/0x2e57f30fbf31aef25ad00b58942b3d7cdeba29f2#code) refuses a mint with "backend sign failed" when the signature does not recover the stored backend key.
- The [admin role holder](https://etherscan.io/address/0xd454fd880846204d608b4b3175a380fb1e50368f) can install a new key with updateAdmin; the backend key cannot.

## Reviewer notes

### Mechanism

The proxy runs the unverified implementation 0x2e57…f29f2 (UUPS). mintPIDVoucher(address payToken, string pid, bytes sig) checks the pay token against the stored USDT and USDC addresses and the pid string, builds a digest that includes the stored admin key (slot 0x1f8), recovers the signer with the ecrecover precompile and reverts with "backend sign failed" unless it equals that key; then it pulls the payment from the caller and mints the next voucher. A call at the block with a well-formed signature of another key reverts with that reason. updateAdmin(address) writes the key and needs ADMIN_ROLE; 0xd454…368f, an account without code that has sent 7 transactions, holds ADMIN_ROLE, UPGRADER_ROLE and DEFAULT_ADMIN_ROLE, and a call of updateAdmin from it succeeds at the block, while the backend key 0x41aa…b559 (no code, nonce 0, signs off chain) is refused for missing the role. The contract is not paused; 3 vouchers exist, and it holds 3 USDT that the role holder can withdraw.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size branch for the backend key: a local trace of the mint path shows no call or code-size read between the recovery and the comparison with the stored key.
- Ruled out: a second mint path: no other mint selector in the code; a direct admin mint was not found.
- Ruled out: permit(address,uint256,uint256,bytes) is the token owner's own signature, and the code asks owners with code through ERC-1271 (a lead from the decompiler, not used on this card).
- Ruled out: offer(address,address,uint256,uint256,uint256,bytes) recovers the offerer's own ECDSA signature ("signer != offerer"); that is a separate notice for offerers, not this key, and is left to the reader.
- Ruled out: the implementation address itself: this card is about the proxy in use; the implementation is not used alone.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
