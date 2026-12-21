---
id: contract-95bb79fd-entry-by-own-signature-only
format: 2
title: Offerers whose accounts take real code can no longer make voucher offers
status: candidate
severity: INFORMATIONAL
justification: Works until an offerer's account takes real code; that offerer's signed offers are then refused.
category: migration-notice
pattern: PQ-21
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
action: Add an ERC-1271 check for offerers whose accounts have real code by an upgrade, before offerers migrate.
evidence_level: bytecode
checks:
- id: offer-sel
  selector: '0x2e57f30fbf31aef25ad00b58942b3d7cdeba29f2'
  fn: offer(address,address,uint256,uint256,uint256,bytes)
  says: the implementation has the offer function
  for:
  - what
- id: offer-match
  call: '0x95bb79fde8052f936b105014f2e36e8ffb86897f'
  data: '0xc22f5587000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec700000000000000000000000055e68b9033ffc76027240aeede218b5c820eaf760000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000002540be3ff00000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000041cd217d66d1603dae988f61cf92d0b6461df2e50c87b8de713fd94da0bcf4c3566405bef48c70e35857c14d011ce8ccbe07b710a44f5e9b8bd5877211d23d83aa1b00000000000000000000000000000000000000000000000000000000000000'
  from: '0xe2f33bd7245acf8afb4fed4c25f145b15126f5ab'
  reverts_with: '!Enough'
  says: an offer signed by the offerer named in the call passes the signature check and stops at the allowance check
    (the offerer approved nothing)
  for:
  - evidence-2
  - justification
  - what
- id: offer-mismatch
  call: '0x95bb79fde8052f936b105014f2e36e8ffb86897f'
  data: '0xc22f5587000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec700000000000000000000000000000000000000000000000000000000000000cc0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000002540be3ff00000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000041cd217d66d1603dae988f61cf92d0b6461df2e50c87b8de713fd94da0bcf4c3566405bef48c70e35857c14d011ce8ccbe07b710a44f5e9b8bd5877211d23d83aa1b00000000000000000000000000000000000000000000000000000000000000'
  from: '0xe2f33bd7245acf8afb4fed4c25f145b15126f5ab'
  reverts_with: signer != offerer
  says: 'the same signature with another offerer named is refused: the recovered key must equal the offerer'
  for:
  - evidence-1
  - justification
  - what
- id: offer-mismatch-code
  call: '0x95bb79fde8052f936b105014f2e36e8ffb86897f'
  data: '0xc22f5587000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec7000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec70000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000002540be3ff00000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000041cd217d66d1603dae988f61cf92d0b6461df2e50c87b8de713fd94da0bcf4c3566405bef48c70e35857c14d011ce8ccbe07b710a44f5e9b8bd5877211d23d83aa1b00000000000000000000000000000000000000000000000000000000000000'
  from: '0xe2f33bd7245acf8afb4fed4c25f145b15126f5ab'
  reverts_with: signer != offerer
  says: with a contract (USDT) as offerer, the call is refused on the recovered key alone; no other way to accept
    it
  for:
  - action
  - evidence-1
  - justification
  - what
- id: offer-junk
  call: '0x95bb79fde8052f936b105014f2e36e8ffb86897f'
  data: '0xc22f5587000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec7000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec70000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000002540be3ff00000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000041111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111b00000000000000000000000000000000000000000000000000000000000000'
  from: '0xe2f33bd7245acf8afb4fed4c25f145b15126f5ab'
  reverts_with: 'ECDSA: invalid signature'
  says: a signature that recovers nothing is refused, for a contract offerer too, so an empty recovery under EIP-8151
    is refused
  for:
  - what
- id: usdt-code
  code: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  is: contract
  says: the offerer used in the refused call has real code
  for:
  - evidence-1
- id: offerer-empty
  code: '0x55e68b9033ffc76027240aeede218b5c820eaf76'
  is: empty
  says: the test offerer whose signature passes is an account without code
  for:
  - evidence-2
- id: upgrade-sel
  selector: '0x2e57f30fbf31aef25ad00b58942b3d7cdeba29f2'
  fn: upgradeTo(address)
  says: the implementation has a UUPS upgrade function
  for:
  - action
- id: role-upgrader
  call: '0x95bb79fde8052f936b105014f2e36e8ffb86897f'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x189ab7a9244df0848122154315af71fe140f3db0fe014031783b0946b8c9d2e3'
  - '0xd454fd880846204d608b4b3175a380fb1e50368f'
  is: true
  says: 0xd454...368f holds UPGRADER_ROLE
  for:
  - action
- id: upgrader-eoa
  nonce: '0xd454fd880846204d608b4b3175a380fb1e50368f'
  is: 7
  says: the role holder is a live account that has sent 7 transactions
  for:
  - action
- id: role-admin
  call: '0x95bb79fde8052f936b105014f2e36e8ffb86897f'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xa49807205ce4d355092ef5a8a18f56e8913cf4a201fbe287825b095693c21775'
  - '0xd454fd880846204d608b4b3175a380fb1e50368f'
  is: true
  says: 0xd454...368f holds ADMIN_ROLE
  for:
  - whose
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
  says: the admin role holder can withdraw the USDT the contract holds
  for:
  - whose
- id: not-paused
  call: '0x95bb79fde8052f936b105014f2e36e8ffb86897f'
  fn: paused()(bool)
  is: false
  says: the contract is not paused
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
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
  note: 'kept: Kept as the author wrote it, a candidate from bytecode. The voucher NFT 0x95bb79fd''s offer() accepts
    an offer only when the offerer''s own ECDSA signature recovers to the offerer (reverts ''signer != offerer''),
    with no ERC-1271 or code check on that path and no unsigned way to make an offer, even for an offerer calling
    itself: an offerer whose account takes real code can no longer make offers, PQ-21, INFORMATIONAL. The upgrader
    key can upgrade the proxy. The refuter agreed with no objections. No corrections by the reader.'
- who: "reader-51"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: offer reverts 'signer != offerer' for another key, even with USDT (code) as offerer, and 'ECDSA: invalid signature' on no recovery, so no ERC-1271 path; own signature reaches '!Enough'"
  claims: "4fedd5be087030efc2ffcb3f431fe9a622b4ed8f4c3f49c1d2c499d8e6f99fdf"
related: []
---

## What happens

This voucher NFT fills an offer only with the offerer's own ECDSA signature; a signature of any other key is refused. An offerer whose account takes real code can no longer make offers here; an EIP-7702 delegation keeps working.

## Evidence

- The [contract code](https://etherscan.io/address/0x2e57f30fbf31aef25ad00b58942b3d7cdeba29f2#code) refuses an offer with "signer != offerer" when the signature recovers another key, even for an offerer with real code.
- On the [voucher contract](https://etherscan.io/address/0x95bb79fde8052f936b105014f2e36e8ffb86897f), the same call with the offerer's own signature passes that check and stops only at "!Enough".

## Reviewer notes

### Mechanism

The proxy runs the unverified UUPS implementation 0x2e57...f29f2. offer(address payToken, address offerer, uint256, uint256, uint256 deadline, bytes sig) checks the pay token and the deadline, builds a digest, recovers the signer with the ecrecover precompile (all gas forwarded) and reverts with "signer != offerer" unless it equals the offerer named in the call; an unrecoverable signature reverts with "ECDSA: invalid signature". It then checks the offerer's allowance ("!Enough"). On a local fork of block 26,438,999 with an offerer funded and approved, the voucher owner's call pulls 1 USDT from the offerer to the caller and moves voucher 1 to the offerer: it is a buy offer filled by the seller. The offerer's signature is the only way to make an offer; no other function trades a voucher against payment. The contract is not paused. The UPGRADER_ROLE holder 0xd454...368f, an account without code that has sent 7 transactions, can upgrade the implementation.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size branch for offerers: on a local fork, an offerer given code that answers the ERC-1271 magic value for any input is never called; a bad signature reverts with "ECDSA: invalid signature" and another key's signature with "signer != offerer", the latter re-run here with USDT, a contract, as offerer.
- Ruled out: a direct path: the 50 selectors of the dispatcher are the ERC-721, enumerable, access-control, pause and upgrade functions plus mintPIDVoucher, offer, permit, change, withdraw, updateAdmin, updatePID, setBaseURI-like and isUsedSig; none trades a voucher for payment without the offerer's signature. A plain ERC-721 transfer moves the voucher but takes no payment.
- Ruled out: a rated issue: the recovery forwards all gas (local fork trace), so nothing breaks under EIP-8151 with nobody migrating; the offer is checked in the same call that fills it, and the offerer can withdraw its allowance at any time, so no party holds a signature it already acted on.
- Ruled out: the backend signer of mintPIDVoucher is a separate card on this contract (rotate the signer); permit(address,uint256,uint256,bytes) is the voucher owner's own signature and, by a decompiler lead, asks owners with code through ERC-1271; not judged here.
- Ruled out: whether any offer was ever filled: no logs were read; the card does not claim use.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
