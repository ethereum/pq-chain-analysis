---
id: linkdropmastercopy-002cbcb7-rotate-signer-before-migrating
format: 2
title: Linkdrop campaign claims stop if a signing key moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Works until a signer key moves to real code; the campaign's master can add a new signer key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x002cbcb7a8e0e04961eb4f0718f7fd0e0bd5354a'
  name: LinkdropMastercopy
  code: verified
  code_url: https://etherscan.io/address/0x8890451c3f26507d1309822a0c15c02df2a03a30#code
  proxy_of: '0x8890451c3f26507d1309822a0c15c02df2a03a30'
  copies: 61
  family: 38d63d3c68d01a37c623d3036c33faf8
  upgradeable: 'no'
value:
  usd: 0
  whose: operator
  basis: held
activity: {}
impact: liveness
action: Add a new signer key with addSigner, and re-sign open links, before moving the master or a signer's account
  to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x8890451c3f26507d1309822a0c15c02df2a03a30'
  file: LinkdropMastercopy.sol
  line: 841
  has: address signer = ECDSA.recover(prefixedHash, _signature);
  says: the linkdrop signer's signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: set
  source: '0x8890451c3f26507d1309822a0c15c02df2a03a30'
  file: LinkdropMastercopy.sol
  line: 842
  has: return isLinkdropSigner[signer];
  says: the recovered address counts only if it is in the stored signer set
  for:
  - evidence-1
  - justification
  - what
- id: precompile
  source: '0x8890451c3f26507d1309822a0c15c02df2a03a30'
  file: LinkdropMastercopy.sol
  line: 316
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is the ecrecover precompile, which EIP-8151 changes
  for:
  - what
- id: add
  source: '0x8890451c3f26507d1309822a0c15c02df2a03a30'
  file: LinkdropMastercopy.sol
  line: 702
  has: function addSigner(address _linkdropSigner) external override payable onlyLinkdropMasterOrFactory returns
    (bool) {
  says: addSigner adds a signer key, callable by the master or the factory
  for:
  - action
  - evidence-2
  - justification
- id: remove
  source: '0x8890451c3f26507d1309822a0c15c02df2a03a30'
  file: LinkdropMastercopy.sol
  line: 713
  has: function removeSigner(address _linkdropSigner) external override onlyLinkdropMaster returns (bool) {
  says: removeSigner removes a signer key, callable by the master
  for:
  - evidence-2
- id: onlymaster
  source: '0x8890451c3f26507d1309822a0c15c02df2a03a30'
  file: LinkdropMastercopy.sol
  line: 601
  has: require(msg.sender == linkdropMaster, "ONLY_LINKDROP_MASTER");
  says: the master's functions check the caller, not a signature
  for:
  - evidence-2
  - justification
- id: masterorfactory
  source: '0x8890451c3f26507d1309822a0c15c02df2a03a30'
  file: LinkdropMastercopy.sol
  line: 606
  has: require (msg.sender == linkdropMaster || msg.sender == address(factory), "ONLY_LINKDROP_MASTER_OR_FACTORY");
  says: addSigner is open to the master or the factory as caller
  for:
  - action
  - evidence-2
- id: pull
  source: '0x8890451c3f26507d1309822a0c15c02df2a03a30'
  file: LinkdropMastercopy.sol
  line: 1002
  has: IERC20(_tokenAddress).transferFrom(linkdropMaster, _receiver, _tokenAmount);
  says: with claim pattern 0, claimed tokens move from the master's wallet
  for:
  - what
  - whose
- id: master
  call: '0x002cbcb7a8e0e04961eb4f0718f7fd0e0bd5354a'
  fn: linkdropMaster()(address)
  is: '0x1fa0fb3a1f51ad334ccfa069740686d850fd5997'
  says: the campaign's master at the block
  for:
  - action
  - evidence-2
  - justification
- id: mastereoa
  code: '0x1fa0fb3a1f51ad334ccfa069740686d850fd5997'
  is: empty
  says: the master is an account without code
  for:
  - action
  - evidence-2
- id: masternonce
  nonce: '0x1fa0fb3a1f51ad334ccfa069740686d850fd5997'
  is: 308
  says: the master has sent 308 transactions, a live key
  for:
  - evidence-2
- id: mastersigner
  call: '0x002cbcb7a8e0e04961eb4f0718f7fd0e0bd5354a'
  fn: isLinkdropSigner(address)(bool)
  args:
  - '0x1fa0fb3a1f51ad334ccfa069740686d850fd5997'
  is: true
  says: the master is in the signer set
  for:
  - evidence-2
- id: init
  call: '0x002cbcb7a8e0e04961eb4f0718f7fd0e0bd5354a'
  fn: initialized()(bool)
  is: true
  says: the clone is initialized
  for:
  - what
- id: paused
  call: '0x002cbcb7a8e0e04961eb4f0718f7fd0e0bd5354a'
  fn: paused()(bool)
  is: false
  says: claims are not paused
  for:
  - what
- id: pattern
  call: '0x002cbcb7a8e0e04961eb4f0718f7fd0e0bd5354a'
  fn: claimPattern()(uint256)
  is: 0
  says: claims transfer pre-minted tokens from the master
  for:
  - what
  - whose
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x002cbcb7a8e0e04961eb4f0718f7fd0e0bd5354a'
  is: 0
  says: the clone holds no ETH
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-002cbcb7, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-39, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Linkdrop campaign clone (verified mastercopy): claims pay only when a stored signer signed with ECDSA;
    initialized and not paused. The master (no code, 308 txs) is a signer and can add and remove signers directly,
    and can already cancel links. Tokens come from the master''s wallet (operator). PQ-17, INFORMATIONAL. Refuter
    agreed; no correction by the reader.'
- who: "reader-39"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Linkdrop campaign clone (verified mastercopy): claims pay only when a stored signer signed with ECDSA; initialized and not paused. The master (no code, 308 txs) is a signer and can add and remove s..."
  claims: "75cf9d6237d8760be46d97a8e2e078d96af473b5c07778c1b74babfa42e8d7c3"
related: []
---

## What happens

This campaign pays a claim link only if a stored signer key signed it with ECDSA; it is set up, not paused, and the tokens come from the master's wallet. A signer whose account takes real code stops counting; an EIP-7702 delegation keeps working.

## Evidence

- [verifyLinkdropSignerSignature](https://etherscan.io/address/0x8890451c3f26507d1309822a0c15c02df2a03a30#code) recovers the signer with ECDSA and accepts it only if it is in the stored signer set.
- The [master](https://etherscan.io/address/0x1fa0fb3a1f51ad334ccfa069740686d850fd5997), an account without code, is a signer and can add or remove signers.

## Reviewer notes

### Mechanism

The address is an EIP-1167 clone of LinkdropMastercopy. claim (ERC20, ERC721 and ERC1155 variants) calls checkClaimParams, which requires whenNotPaused, an unclaimed, uncanceled, unexpired link, then verifyLinkdropSignerSignature: OpenZeppelin ECDSA.recover over the claim terms, accepted when isLinkdropSigner[signer] is true (lines 841-842, 1325-1326, 1760-1761), and a receiver signature by the link key. initialize puts linkdropMaster in the signer set (line 592). addSigner (onlyLinkdropMasterOrFactory, line 702) and removeSigner (onlyLinkdropMaster, line 713) change the set; both check msg.sender, so the master can still call them after its own account takes real code. With claimPattern 0, tokens move by transferFrom from linkdropMaster (line 1002).

### Checks

- Header facts: this address alone, at block 26,438,999; 61 addresses run this code.
- Ruled out: an ERC-1271 path for signers with code: the signer check has none; the recovered address is only looked up in isLinkdropSigner.
- Ruled out: a fixed gas amount: recovery uses Solidity's ecrecover builtin (line 316), which forwards the remaining gas.
- Ruled out: a signature another party relies on (rated issue): links already handed out can be cancelled by the master (cancel, line 660) and their tokens come from the master's own allowance, so the signer can take them back without migrating.
- Ruled out: the link key's receiver signature: it is a one-off key per link, held by whoever holds the link, not a stored key of the campaign.
- Ruled out: path closed: at the block the clone is initialized, not paused, and its master is an account without code that has sent 308 transactions.
- Ruled out: withdraw sends ETH to the master with a 2,300-gas transfer, but the clone holds 0 ETH and destroy (selfdestruct to the master) is another exit.
- Ruled out: other signers: addSigner emits no event, so signers other than the master cannot be listed from state; only the master's entry was read (true).
- Ruled out: copies: the row reports 61 addresses running this code; the dossier lists none and they were not enumerated here. This address is in use on its own: it is initialized with its own master.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
