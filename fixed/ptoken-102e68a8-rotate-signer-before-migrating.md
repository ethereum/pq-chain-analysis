---
id: ptoken-102e68a8-rotate-signer-before-migrating
format: 2
title: Trusted signer account already holds real code; approvals stop under the change
status: candidate
severity: INFORMATIONAL
justification: Relayed calls stop under the change with nobody acting; a signer key whose account keeps no real
  code restores them.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x102e68a8c7e437b715df684c7cc7f35d2f69750e'
  name: PToken
  code: verified
  code_url: https://etherscan.io/address/0xa990a66bc8db3bd07eb1b1d73c5c3009739c4505#code
  proxy_of: '0xa990a66bc8db3bd07eb1b1d73c5c3009739c4505'
  copies: 9
  family: bafec3d317c2fa908738da5933150fe3
  upgradeable: 'yes'
  admin: '0xdc2c547f6b6a89f1d96d66d50fdcbd69979aee2a'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Install a signer key whose account keeps no real code, with setTrustedSigner, before relying on relayed
  calls under the change.
evidence_level: source
checks:
- id: recover
  source: '0xa990a66bc8db3bd07eb1b1d73c5c3009739c4505'
  file: contracts/ERC777GSN.sol
  line: 96
  has: if (keccak256(blob).toEthSignedMessageHash().recover(signature) == gsnTrustedSigner) {
  says: the relayed call's approval signature is recovered with ECDSA and must match the stored trusted signer
  for:
  - evidence-1
  - justification
  - what
- id: reject
  source: '0xa990a66bc8db3bd07eb1b1d73c5c3009739c4505'
  file: contracts/ERC777GSN.sol
  line: 99
  has: return _rejectRelayedCall(uint256(GSNErrorCodes.INVALID_SIGNER));
  says: any other recovery rejects the relayed call
  for:
  - evidence-1
  - what
- id: setter
  source: '0xa990a66bc8db3bd07eb1b1d73c5c3009739c4505'
  file: contracts/ERC777GSN.sol
  line: 49
  has: function setTrustedSigner(address _gsnTrustedSigner) public onlyOwner {
  says: the owner-only function that replaces the stored signer
  for:
  - action
  - evidence-2
  - what
- id: signer
  call: '0x102e68a8c7e437b715df684c7cc7f35d2f69750e'
  fn: gsnTrustedSigner()(address)
  is: '0xb5977b683c64fce80a1f5b587964b6f77ee6cfdb'
  says: the stored trusted signer at the block
  for:
  - notes
- id: signercode
  code: '0xb5977b683c64fce80a1f5b587964b6f77ee6cfdb'
  is: contract
  bytes: 171
  says: the signer account holds 171 bytes of real code, not an EIP-7702 delegation
  for:
  - evidence-3
  - justification
  - what
- id: owner
  call: '0x102e68a8c7e437b715df684c7cc7f35d2f69750e'
  fn: owner()(address)
  is: '0x26e7622061158f7e66ce9253dbcc4ad7b4c0e236'
  says: the owner that can call setTrustedSigner
  for:
  - action
  - what
- id: ownercode
  code: '0x26e7622061158f7e66ce9253dbcc4ad7b4c0e236'
  is: empty
  says: the owner account holds no code, so it can still sign the call
  for:
  - action
  - what
- id: ownernonce
  nonce: '0x26e7622061158f7e66ce9253dbcc4ad7b4c0e236'
  min: 1
  says: the owner account has sent transactions
  for:
  - notes
- id: supply
  call: '0x102e68a8c7e437b715df684c7cc7f35d2f69750e'
  fn: totalSupply()(uint256)
  is: 5065388923544549410000000
  says: the total supply at the block (18 decimals, about 5.07 million pLIBRE); tokens exist, so the token has holders
  for:
  - notes
- id: hub
  call: '0x102e68a8c7e437b715df684c7cc7f35d2f69750e'
  fn: getHubAddr()(address)
  is: '0xd216153c06e857cd7f72665e0af1d7d82172f494'
  says: the relay hub the recipient trusts
  for:
  - what
- id: hubfloat
  call: '0x102e68a8c7e437b715df684c7cc7f35d2f69750e'
  fn: balanceOf(address)(uint256)
  args:
  - '0xD216153c06E857cD7f72665E0aF1d7D82172F494'
  is: '0'
  says: the relay hub holds none of this token at the block, so no relayed float sits there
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
- who: r-102e68a8, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: refuted
  note: 'disagree: severity: the break happens at activation with nobody migrating - the signer''s account already
    holds 171 bytes of real code at the block - so the migration-notice escape does not apply; rate LOW: a simple
    update (the live owner''s setTrustedSigner) fixes it and the same act stays open by direct transfers.; the card
    could say what the signer''s code is: a GnosisSafe v1.3.0 proxy whose account has never sent a transaction (nonce
    1, the initial contract nonce), which suggests the relayed path never w'
- who: reader-80, the reader who settled the row
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated LOW to INFORMATIONAL: PQ-17 migration notice. The trusted signer''s account already
    holds 171 bytes of real code (not a 7702 delegation), so the signed path is not active at the block and reads
    empty under the change; the refuter argued this makes it a break with a simple fix (LOW), but the registry''s
    category for PQ-17 is migration-notice, always INFORMATIONAL, and the refuter''s argument is recorded in the
    card''s Reviewer notes. The live owner (code-less, nonce 88) can restore the path with setTrustedSigner; holders''
    direct sends never touch the check. The signer account is a GnosisSafe v1.3.0 proxy whose owners are unreadable
    on chain, so the card stays a candidate on whether anyone holds its key and whether the stored relay hub still
    relays to this token.'
- who: "reader-80"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim settles: the re-run checks match the cited lines (recover line 96, reject line 99, owner-only setTrustedSigner), signercode shows 171 bytes of real code at the stored signer, the owner is a live code-less key, and the card states the signed path is not active at the block."
  claims: "a247531aebc99901606740ad7646015ca6df3ac1445576728733550af8cc7cab"
related: []
---

## What happens

A relayed call passes only when its signature recovers to the stored trusted signer. The signer's account already holds real code, so the path is not active at the block and reads empty under the change. The hub holds none of this token; the live owner can install a fresh signer key.

## Evidence

- [acceptRelayedCall](https://etherscan.io/address/0xa990a66bc8db3bd07eb1b1d73c5c3009739c4505#code) recovers the approval signature and accepts only a recovery to the stored trusted signer.
- [setTrustedSigner](https://etherscan.io/address/0xa990a66bc8db3bd07eb1b1d73c5c3009739c4505#code) is owner-only and writes the stored trusted signer.
- The [stored trusted signer's account](https://etherscan.io/address/0xb5977b683c64fce80a1f5b587964b6f77ee6cfdb) held 171 bytes of real code at the block.

## Reviewer notes

### Mechanism

This address is an EIP-1967 transparent proxy over implementation 0xa990a66bc8db3bd07eb1b1d73c5c3009739c4505 (PToken, an ERC-777 token on the GSN recipient base). The recipient's relay hub is the GSN v1 default hub written in its base at initialization (GSNRecipientUpgradeable.sol line 28); getHubAddr() reads 0xD216153c06E857cD7f72665E0aF1d7D82172F494 at the block. The hub calls acceptRelayedCall (ERC777GSN.sol lines 67-101): approvalData decodes into a fee rate and a signature, which must recover from the hash of the fee rate, relay, sender, calldata, fee, gas price, gas limit, nonce, hub and this address to the stored gsnTrustedSigner (line 96); any other recovery returns INVALID_SIGNER (line 99). gsnTrustedSigner() reads 0xb5977b683c64fce80a1f5b587964b6f77ee6cfdb at the block; that account holds 171 bytes of real code beginning 0x60806040, not the 0xef0100 designator of an EIP-7702 delegation, so under EIP-8151 the recovery returns nothing, the comparison fails, and every relayed call is rejected. The same account is the fee target; _postRelayedCall (lines 103-115) charges the relayed sender a fee in this token and sends it there. setTrustedSigner (line 49) is the only function that writes the stored signer and is guarded by onlyOwner; owner() reads 0x26e7622061158f7e66ce9253dbcc4ad7b4c0e236, an account with no code that has sent transactions, so a live key can install a new signer. Holders' direct calls never run acceptRelayedCall, so paying gas still moves tokens.

### Checks

- Header facts: this address alone, at block 26,438,999; 9 addresses run this code.
- Ruled out: An ERC-1271 path for the signer with code: acceptRelayedCall (lines 67-101) compares the recovery only with the stored signer and has no isValidSignature call.
- Ruled out: A closed path: the owner is a code-less account (ownercode) that can call setTrustedSigner, so a new signer can be installed; the path is not closed for good.
- Ruled out: A user-signature break: the recovered address is the trusted signer, not the token holder, and holders' direct sends bypass acceptRelayedCall.
- Ruled out: Replays: the dossier lists no replays for this code.
- Ruled out: Other copies: the dossier's copy table is empty for this row, so the card is about this proxy alone.

### Questions

- Whether the relay hub at the stored address still relays calls to this token at the block is not read.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-18: reviewed again and rewritten from checks that were re-run.
