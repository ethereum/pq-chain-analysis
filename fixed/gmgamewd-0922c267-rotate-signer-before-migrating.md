---
id: gmgamewd-0922c267-rotate-signer-before-migrating
format: 2
title: Game withdrawal signer must be replaced before taking real code
status: candidate
severity: INFORMATIONAL
justification: Nothing breaks until the signer's account takes real code, and the owner can then install a new signer
  key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0922c267ff86ff17d8b20d2c4be9950e01a08d81'
  name: GmGameWD
  code: verified
  code_url: https://etherscan.io/address/0x0922c267ff86ff17d8b20d2c4be9950e01a08d81#code
  copies: 2
  family: 7cb18973e9d29bd4118a6266670154a1
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: If the owner sets a signer with changeSigner, replace it the same way before that signer's account moves
  to real code.
evidence_level: source
checks:
- id: wd-sel
  selector: '0x0922c267ff86ff17d8b20d2c4be9950e01a08d81'
  fn: GmGame_WD(address,uint256,string,string,uint256,bytes)
  says: the withdrawal function is in the code
  for:
  - what
- id: recover-cmp
  bytecode: '0x0922c267ff86ff17d8b20d2c4be9950e01a08d81'
  has: 60335f9054906101000a900473ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff16
  says: verifyMessage loads the signer address from slot 0x33 to compare it with the recovered address
  for:
  - evidence-1
  - justification
  - what
- id: bad-sig
  bytecode: '0x0922c267ff86ff17d8b20d2c4be9950e01a08d81'
  has: 696e76616c6964207369676e6174757265
  says: a mismatch reverts with 'invalid signature'
  for:
  - what
- id: zero-revert
  call: '0x0922c267ff86ff17d8b20d2c4be9950e01a08d81'
  data: '0xf962a22a000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000001610000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000410000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: '0xf645eedf'
  says: a signature that recovers to zero is refused before the comparison, so the unset signer lets nothing through
  for:
  - what
- id: signer
  storage: '0x0922c267ff86ff17d8b20d2c4be9950e01a08d81'
  slot: '0x33'
  is: '0x0000000000000000000000010000000000000000000000000000000000000000'
  says: the signer address is zero and the status flag is 1
  for:
  - evidence-1
  - what
- id: setter-sel
  selector: '0x0922c267ff86ff17d8b20d2c4be9950e01a08d81'
  fn: changeSigner(address)
  says: a function to replace the signer is in the code
  for:
  - action
  - evidence-2
  - justification
- id: owner
  storage: '0x0922c267ff86ff17d8b20d2c4be9950e01a08d81'
  slot: '0x32'
  is: '0x000000000000000000000000b67b1f3dde12e54bbd65a2358a806afb0410d627'
  says: the owner checked by changeSigner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-eoa
  code: '0xb67b1f3dde12e54bbd65a2358a806afb0410d627'
  is: empty
  says: the owner is an account without code
  for:
  - evidence-2
  - justification
- id: not-owner
  call: '0x0922c267ff86ff17d8b20d2c4be9950e01a08d81'
  fn: changeSigner(address)()
  args:
  - '0x0000000000000000000000000000000000000001'
  reverts_with: Caller is not owner
  says: changeSigner refuses any caller but the owner
  for:
  - evidence-2
- id: owner-can-set
  call: '0x0922c267ff86ff17d8b20d2c4be9950e01a08d81'
  fn: changeSigner(address)()
  args:
  - '0x0000000000000000000000000000000000000001'
  from: '0xb67b1f3dde12e54bbd65a2358a806afb0410d627'
  is: ''
  says: the owner can still set a new signer
  for:
  - action
  - justification
  - what
- id: src-cmp
  source: '0x0922c267ff86ff17d8b20d2c4be9950e01a08d81'
  file: GmGameWD.sol
  lines:
  - 3223
  - 3229
  has: ) == signer,
  says: verifyMessage requires the ECDSA-recovered address to be the stored signer, else 'invalid signature'
  for:
  - evidence-1
- id: src-setter
  source: '0x0922c267ff86ff17d8b20d2c4be9950e01a08d81'
  file: GmGameWD.sol
  lines:
  - 3166
  - 3168
  has: function changeSigner(address _newSigner) public isOwner (){
  says: only the owner replaces the signer
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: reader-31, the reader who settled the row (also its author)
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: GmGameWD (verified): GmGame_WD pays tokens only when verifyMessage finds the ECDSA-recovered
    address equal to the stored signer (GmGameWD.sol 3223-3229); only the owner (an account without code) replaces
    it with changeSigner (3166). Re-rated LOW -> INFORMATIONAL PQ-17 (migration notice). No signer is set at the
    block, so nothing passes now; dormant, since the owner can set one. Candidate: whether this copy is in use (the
    row records one transaction in its 90-day window). The same code runs with a live signer at 0xf11849bd…ae00,
    added as the family''s parent row. Reader corrections: the action no longer contradicts itself (first refuter);
    the header, evidence and checks cite the verified source, which the shipped dossier missed (verifier).'
- who: "reader-31"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: withdrawal recovers to stored signer (GmGameWD.sol:3223-3229), slot 0x33 signer is zero at the block, owner EOA can call changeSigner (3166)"
  claims: "1bc3aec60486101c200562cb8fad61f0483f8f73d042761a86f5cf4796aaa24b"
related: []
---

## What happens

A withdrawal pays tokens to its caller only with a signature from one signer key kept in storage. That key is unset at the block, so no withdrawal passes now; the owner can set it at any time. Once set, a signer whose account takes real code stops counting; an EIP-7702 delegation keeps working.

## Evidence

- [Verified source](https://etherscan.io/address/0x0922c267ff86ff17d8b20d2c4be9950e01a08d81#code), GmGameWD.sol lines 3223-3229: a withdrawal's signature must recover to the stored signer.
- [Verified source](https://etherscan.io/address/0x0922c267ff86ff17d8b20d2c4be9950e01a08d81#code), GmGameWD.sol line 3166: changeSigner, open only to the owner, replaces the signer.

## Reviewer notes

### Mechanism

Verified GmGameWD (solc 0.8, OpenZeppelin ECDSA and ReentrancyGuard). GmGame_WD(token,amount,string,string,deadline,sig) (0xd35756bb) requires the status flag (slot 0x33 byte 20, set to 1), deadline >= timestamp, and a message id not used before (mapping at slot 0x34). It hashes the arguments with the caller's address, wraps them in the eth_sign prefix and calls verifyMessage at 0x621: ECDSA.recover (reverts ECDSAInvalidSignature 0xf645eedf on a zero result), then compares the recovered address (EQ at 0x6ed) with the address in the low 20 bytes of slot 0x33, reverting 'invalid signature' otherwise. It then checks the contract's token balance and transfers the amount to the caller. changeSigner(address) (0xaad2b723, at 0x222) requires CALLER == slot 0x32 (owner) and writes the low 20 bytes of slot 0x33. changeStatusSc toggles the flag under the same owner check. At block 26,438,999 slot 0x33 holds signer 0x0 with the flag at 1; slot 0x32 holds owner 0xb67b1f3dde12e54bbd65a2358a806afb0410d627, an account with no code (nonce 5). Address constants in the code: only the 0xff..ff mask (PUSH20); PUSH32 constants are error selectors, strings and the withdrawal event topic. The only key the signature path compares against is the stored signer in slot 0x33. Use: the row records one transaction in 90 days (2026-10-28); the dossier found none. The same code runs at 0xf11849bd…ae00 with a live signer.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with code: no 0x1626ba7e or 0x20c13b0b selector in the code, and the recovery compares one address only.
- Ruled out: a direct withdrawal by the signer or the owner: the six selectors are getStatusSc, changeStatusSc, changeSigner, GmGame_WD, verifyMessage and getEthSignedMessageHash; only GmGame_WD moves tokens.
- Ruled out: a usable path with the unset signer: a recovery of zero reverts with ECDSAInvalidSignature before the comparison (call with an all-zero signature).
- Ruled out: path closed for good: the owner is an account without code that can still call changeSigner (call from the owner succeeds), so the path is dormant, not closed.
- Ruled out: funds at stake here: the address holds no ETH or tokens and had no calls in the last 90 days; the row's value is held by the copy 0xf11849bdcebbae03b26282b8b297749993d7ae00, which runs the same code with its own state.

### Questions

- Is this copy in use? The row records one transaction in the 90 days before the block, and no signer is set; if the owner never adopts it, it is a retired copy and the card belongs to 0xf11849bd…ae00.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
