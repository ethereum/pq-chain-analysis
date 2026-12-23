---
id: ptoken-d471f96d-rotate-signer-before-migrating
format: 2
title: pSAFEMOON relayed calls stop if the relay signer moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the relay signer's account takes real code; the owner can replace that key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd471f96de6d91f7ab67d78c38b46e9eb75ff8418'
  name: PToken
  code: verified
  code_url: https://etherscan.io/address/0xe307c4e649ebe7589f46f09ddbd47345c4739133#code
  proxy_of: '0xe307c4e649ebe7589f46f09ddbd47345c4739133'
  copies: 2
  family: 3a19314a578871b7d0dd33143371a9ec
  upgradeable: 'yes'
  admin: '0x92a6402087c86c221f4adec2bc11e275e36fd78a'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the relay signer with setTrustedSigner before that signer's account moves to real code.
evidence_level: source
checks:
- id: recover
  source: '0xe307c4e649ebe7589f46f09ddbd47345c4739133'
  file: PToken.sol
  lines:
  - 2877
  - 2881
  has: if (keccak256(blob).toEthSignedMessageHash().recover(signature) == gsnTrustedSigner) {
  says: acceptRelayedCall approves only if the recovered signer is the stored gsnTrustedSigner, else rejects
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0xe307c4e649ebe7589f46f09ddbd47345c4739133'
  file: PToken.sol
  lines:
  - 2830
  - 2833
  has: function setTrustedSigner(address _gsnTrustedSigner) public onlyOwner {
  says: the owner replaces the trusted signer
  for:
  - action
  - evidence-2
  - justification
- id: direct
  source: '0xe307c4e649ebe7589f46f09ddbd47345c4739133'
  file: PToken.sol
  lines:
  - 1325
  - 1330
  has: if (msg.sender != getHubAddr()) {
  says: a caller other than the hub acts as itself, without a relay signature
  for:
  - what
- id: signer
  call: '0xd471f96de6d91f7ab67d78c38b46e9eb75ff8418'
  fn: gsnTrustedSigner()(address)
  is: '0xa8110626e050715e8fdd5d00ba2d09e0d216e3cc'
  says: the stored relay signer at the block
  for:
  - action
  - what
- id: signercode
  code: '0xa8110626e050715e8fdd5d00ba2d09e0d216e3cc'
  is: empty
  says: the relay signer has no code today
  for:
  - notes
- id: owner
  call: '0xd471f96de6d91f7ab67d78c38b46e9eb75ff8418'
  fn: owner()(address)
  is: '0x789e39e46117dfaf50a1b53a98c7ab64750f9ba3'
  says: the owner that can call setTrustedSigner
  for:
  - action
  - evidence-2
  - justification
- id: ownernonce
  nonce: '0x789e39e46117dfaf50a1b53a98c7ab64750f9ba3'
  is: 103
  says: the owner is an account that has sent 103 transactions
  for:
  - action
  - evidence-2
  - justification
- id: ownercode
  code: '0x789e39e46117dfaf50a1b53a98c7ab64750f9ba3'
  is: empty
  says: the owner has no code
  for:
  - notes
- id: hub
  call: '0xd471f96de6d91f7ab67d78c38b46e9eb75ff8418'
  fn: getHubAddr()(address)
  is: '0xd216153c06e857cd7f72665e0af1d7d82172f494'
  says: the relay hub this token trusts
  for:
  - what
- id: deposit
  call: '0xd216153c06e857cd7f72665e0af1d7d82172f494'
  fn: balanceOf(address)(uint256)
  args:
  - '0xd471f96de6d91f7ab67d78c38b46e9eb75ff8418'
  is: 0
  says: the hub holds no deposit to pay relayed calls to this token
  for:
  - what
- id: symbol
  call: '0xd471f96de6d91f7ab67d78c38b46e9eb75ff8418'
  fn: symbol()(string)
  is: pSAFEMOON
  says: the token's symbol
  for:
  - what
- id: runs
  call: '0xd471f96de6d91f7ab67d78c38b46e9eb75ff8418'
  data: '0x83947ea00000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000186a00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000016000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004a9059cbb0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000041111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111b00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: 'ECDSA: invalid signature'
  says: at this address acceptRelayedCall reaches ecrecover; a signature that recovers nothing reverts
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
- who: r-d471f96d, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-148, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 notice: pSAFEMOON pToken''s GSN relay checks the stored gsnTrustedSigner; the live owner
    can setTrustedSigner; relay deposit empty (dormant). LOW -> INFORMATIONAL. Refuter agrees.'
- who: "reader-148"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check of the source or the node at the block; the signature path, the fix path and the rating hold."
  claims: "1da257ef41ec8f31d0bb80bd7388289f2de8ec7f9aa946db8d9223706a29d189"
related: []
---

## What happens

This pSAFEMOON token accepts gas-relayed calls only when one stored key signs their approval, checked with ECDSA. If that key's account takes real code, relayed calls are refused; direct calls keep working. Today the relay hub holds no deposit for it to pay relays.

## Evidence

- [acceptRelayedCall](https://etherscan.io/address/0xe307c4e649ebe7589f46f09ddbd47345c4739133#code) approves a relayed call only if the recovered signer equals the stored gsnTrustedSigner.
- The [owner](https://etherscan.io/address/0x789e39e46117dfaf50a1b53a98c7ab64750f9ba3) can replace that signer with setTrustedSigner.

## Reviewer notes

### Mechanism

The proxy delegates to the PToken implementation. The GSN v1 relay hub calls acceptRelayedCall before relaying a call; it decodes a fee rate and a signature from approvalData, hashes the relay parameters, recovers the signer with OpenZeppelin ECDSA (ecrecover, reverting on a zero result) and approves only if it equals gsnTrustedSigner, else rejects with INVALID_SIGNER. setTrustedSigner (onlyOwner) replaces the key. The owner at the block is an account with no code and 103 transactions; the signer has no code. Under EIP-8151 a signer with real code recovers nothing, ECDSA reverts and the hub rejects. _msgSender returns msg.sender for any caller that is not the hub, so holders still transfer and redeem directly. The hub's deposit for this recipient is 0, so relayers have nothing to charge until someone deposits.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with code: acceptRelayedCall only recovers and compares (line 2877), no isValidSignature call.
- Ruled out: other recoveries: the ECDSA library is used only at line 2877; the user's own relay signature is checked by the hub, not here.
- Ruled out: a fixed gas amount here: this code forwards all the gas it gets to the recovery; any budget the hub sets for acceptRelayedCall is the hub's, and the hub holds no deposit for this token today.
- Ruled out: path closed for good: the deposit is 0, but anyone can deposit at the hub for this recipient, and the owner is live, so the path can reopen.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
