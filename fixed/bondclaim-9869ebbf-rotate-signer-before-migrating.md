---
id: bondclaim-9869ebbf-rotate-signer-before-migrating
format: 2
title: Bond claim server key must be replaced before it moves to real code
status: candidate
severity: INFORMATIONAL
justification: Works until the server key moves to real code; the owner can then set a new server by a direct call.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9869ebbf4eeaaadf2fa4354217446658edc9e8c7'
  name: BondClaim
  code: verified
  code_url: https://etherscan.io/address/0x9869ebbf4eeaaadf2fa4354217446658edc9e8c7#code
  copies: 1
  upgradeable: 'no'
  admin: '0x7b9a6faa0ff6a59e7e7f06b61f99af53021d95cd'
value:
  usd: 497
  whose: mixed
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Have the owner call setServer with a new key before the server's account moves to real code.
evidence_level: source
checks:
- id: name
  source: '0x9869ebbf4eeaaadf2fa4354217446658edc9e8c7'
  file: contracts/bonds/BondClaim.sol
  line: 16
  has: contract BondClaim is Ownable, ReentrancyGuard {
  says: the verified contract is BondClaim
  for:
  - name
- id: verify-sig
  source: '0x9869ebbf4eeaaadf2fa4354217446658edc9e8c7'
  file: contracts/bonds/BondClaim.sol
  lines:
  - 206
  - 210
  has: 'require(recoveredSigner == server, "BondClaim: Invalid signature");'
  says: claim recovers the ECDSA signer of the bond data and reverts unless it is the stored server
  for:
  - evidence-1
  - justification
  - what
- id: bond-owner
  source: '0x9869ebbf4eeaaadf2fa4354217446658edc9e8c7'
  file: contracts/bonds/BondClaim.sol
  line: 192
  has: require(bonds.ownerOf(bond.id) == msg.sender
  says: only the bond NFT's owner can claim it
  for:
  - what
- id: payout
  source: '0x9869ebbf4eeaaadf2fa4354217446658edc9e8c7'
  file: contracts/bonds/BondClaim.sol
  lines:
  - 218
  - 219
  has: usdc.safeTransfer(msg.sender, bond.value);
  says: claim burns the bond NFT and pays its value in USDC to the holder
  for:
  - what
  - whose
- id: only-admin
  source: '0x9869ebbf4eeaaadf2fa4354217446658edc9e8c7'
  file: contracts/bonds/BondClaim.sol
  lines:
  - 84
  - 87
  has: 'require(admins[msg.sender] || msg.sender == owner(), "BondClaim: Caller is not an admin");'
  says: onlyAdmin admits an address on the admin list or the owner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: set-server
  source: '0x9869ebbf4eeaaadf2fa4354217446658edc9e8c7'
  file: contracts/bonds/BondClaim.sol
  lines:
  - 172
  - 175
  has: function setServer(address _server) external onlyAdmin {
  says: setServer replaces the server key, for an admin or the owner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: withdraw
  source: '0x9869ebbf4eeaaadf2fa4354217446658edc9e8c7'
  file: contracts/bonds/BondClaim.sol
  lines:
  - 239
  - 241
  has: function withdraw(uint256 amount) external onlyOwner {
  says: the owner can withdraw the USDC to itself
  for:
  - whose
- id: server
  call: '0x9869ebbf4eeaaadf2fa4354217446658edc9e8c7'
  fn: server()(address)
  is: '0x7b9a6faa0ff6a59e7e7f06b61f99af53021d95cd'
  says: the stored server key at the block
  for:
  - evidence-2
  - what
- id: owner
  call: '0x9869ebbf4eeaaadf2fa4354217446658edc9e8c7'
  fn: owner()(address)
  is: '0x7b9a6faa0ff6a59e7e7f06b61f99af53021d95cd'
  says: the owner is the same account as the server
  for:
  - action
  - evidence-2
  - justification
- id: owner-admin
  call: '0x9869ebbf4eeaaadf2fa4354217446658edc9e8c7'
  fn: admins(address)(bool)
  args:
  - '0x7b9a6faa0ff6a59e7e7f06b61f99af53021d95cd'
  is: 'true'
  says: the owner is also on the admin list
  for:
  - justification
- id: owner-code
  code: '0x7b9a6faa0ff6a59e7e7f06b61f99af53021d95cd'
  is: empty
  says: the server and owner account has no code at the block
  for:
  - action
  - evidence-2
- id: owner-nonce
  nonce: '0x7b9a6faa0ff6a59e7e7f06b61f99af53021d95cd'
  is: 116
  says: the server and owner account has sent 116 transactions, so it is live
  for:
  - evidence-2
- id: active-call
  call: '0x9869ebbf4eeaaadf2fa4354217446658edc9e8c7'
  fn: isClaimActive()(bool)
  is: 'true'
  says: claims are active at the block
  for:
  - what
- id: usdc
  call: '0x9869ebbf4eeaaadf2fa4354217446658edc9e8c7'
  fn: usdc()(address)
  is: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  says: the payout token is USDC
  for:
  - what
- id: sel-1271
  selector: '0x9869ebbf4eeaaadf2fa4354217446658edc9e8c7'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the contract has no ERC-1271 function
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-9869ebbf, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-35, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: BondClaim (verified source): USDC claims to bond NFT holders pay only on an ECDSA signature from
    the server key, which the owner or an admin replaces with setServer; owner and server are the same live account.
    PQ-17, INFORMATIONAL (re-rated from LOW), candidate (open question: other admins). The first card check rejected
    code: bytecode; after #956 review.submit reads the verified source and writes code: verified. Refuter agreed.'
- who: "reader-35"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claim requires the ECDSA signer to equal server (BondClaim.sol:206-210); setServer (172-175) is onlyAdmin; server=owner, a live plain account (nonce 116); claims active"
  claims: "ea284e1a88fe6a04581edba787cc4db8e2b124ddfe0aafca0fc4b235b32f6c1e"
related: []
---

## What happens

The contract pays USDC to a bond NFT holder whose claim is signed with ECDSA by a stored server key; claims are open at the block. If the server's account moves to real code, claims fail until the owner or an admin sets a new server; an EIP-7702 delegation keeps working.

## Evidence

- [claim](https://etherscan.io/address/0x9869ebbf4eeaaadf2fa4354217446658edc9e8c7#code) recovers the signer of the bond data with ECDSA and reverts unless it equals the stored server.
- [setServer](https://etherscan.io/address/0x9869ebbf4eeaaadf2fa4354217446658edc9e8c7#code) lets an admin or the owner replace the server; the owner is the server key itself, a plain account.

## Reviewer notes

### Mechanism

BondClaim (contracts/bonds/BondClaim.sol). claim(encodedBond, signature) (lines 183-222) is nonReentrant and needs isClaimActive. It decodes a bond id and value, requires the caller to own the bond NFT (line 192), the bond not blacklisted and not claimed, value > 0 and enough USDC (lines 195-204). It hashes encodedBond, applies the Ethereum signed-message prefix, recovers the signer with OpenZeppelin ECDSA.recover (ecrecover, all remaining gas) and requires it to equal server (lines 206-210). It then records the claim, sends the bond NFT to the dead address and transfers the value in USDC to the caller (lines 213-219). setServer (lines 172-175) is onlyAdmin: an address on the admins mapping or the owner (lines 84-87); it rejects the zero address. withdraw (lines 239-241) is onlyOwner and sends USDC to the owner. At the block the server and the owner are the same plain account (no code, nonce 116), also an admin; claims are active and the contract holds about 497 USDC. Five bonds were claimed; no call in the last 90 days.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a server with code: claim compares the ECDSA-recovered address with server only (lines 207-210), and the code has no isValidSignature function.
- Ruled out: a gas amount fixed in the code: ECDSA.recover calls ecrecover with all remaining gas, so nothing breaks under EIP-8151 with nobody migrating.
- Ruled out: a closed path: isClaimActive is true at the block and the owner is a live plain account (nonce 116) that can toggle claims and replace the server.
- Ruled out: a direct path for bond holders: claim always requires the server signature; the only unsigned exit for the USDC is the owner's withdraw, which pays the owner, not the holders.
- Ruled out: copies: the dossier lists no other address running this code.

### Questions

- Which accounts besides the owner are on the admin list that setServer accepts? toggleAdmin (lines 125-128) sets it, so only past calls show its members.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
