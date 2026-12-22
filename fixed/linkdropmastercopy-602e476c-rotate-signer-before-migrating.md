---
id: linkdropmastercopy-602e476c-rotate-signer-before-migrating
format: 2
title: Linkdrop claims stop if its signing key's account moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Works until a signing key's account takes real code; the linkdrop master can add a new key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x602e476c70feef069f5ba1c1b1138d13f6f60ee8'
  name: LinkdropMastercopy
  code: verified
  code_url: https://etherscan.io/address/0x935233b6def3230b3c315516c35c092f18424762#code
  proxy_of: '0x935233b6def3230b3c315516c35c092f18424762'
  copies: 30
  family: e571103166b23588de0331d6ff748542
  upgradeable: 'no'
  admin: '0xadea4080b6b3ca8cab081ce839b3693dbba8d480'
value:
  usd: 2635
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Add a new signing key with addSigner and reissue unclaimed links before the master key's account moves to
  real code.
evidence_level: source
checks:
- id: recover
  source: '0x935233b6def3230b3c315516c35c092f18424762'
  file: LinkdropMastercopy.sol
  lines:
  - 1615
  - 1616
  has: return isLinkdropSigner[signer];
  says: the link signature is recovered with ECDSA and accepted only if the recovered address is a stored signing
    key
  for:
  - evidence-1
  - justification
  - what
- id: init
  source: '0x935233b6def3230b3c315516c35c092f18424762'
  file: LinkdropMastercopy.sol
  line: 787
  has: isLinkdropSigner[linkdropMaster] = true;
  says: initialize makes the linkdrop master a signing key
  for:
  - what
- id: add
  source: '0x935233b6def3230b3c315516c35c092f18424762'
  file: LinkdropMastercopy.sol
  line: 887
  has: function addSigner(address _linkdropSigner) external override payable onlyLinkdropMasterOrFactory returns
    (bool) {
  says: the linkdrop master or the factory can add a signing key by direct call
  for:
  - action
  - evidence-2
  - justification
  - what
- id: withdraw
  source: '0x935233b6def3230b3c315516c35c092f18424762'
  file: LinkdropMastercopy.sol
  line: 857
  has: linkdropMaster.transfer(address(this).balance);
  says: the master can withdraw all the ETH the contract holds
  for:
  - whose
- id: master
  call: '0x602e476c70feef069f5ba1c1b1138d13f6f60ee8'
  fn: linkdropMaster()(address)
  is: '0xf92f4c77ab90b6e0ee2ccb24fa176d151c5ba9d0'
  says: the linkdrop master at the block
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: signer
  call: '0x602e476c70feef069f5ba1c1b1138d13f6f60ee8'
  fn: isLinkdropSigner(address)(bool)
  args:
  - '0xf92f4c77ab90b6e0ee2ccb24fa176d151c5ba9d0'
  is: true
  says: the master's key is a signing key at the block
  for:
  - action
  - what
- id: mastercode
  code: '0xf92f4c77ab90b6e0ee2ccb24fa176d151c5ba9d0'
  is: empty
  says: the master's account has no code at the block
  for:
  - what
- id: owner
  call: '0x602e476c70feef069f5ba1c1b1138d13f6f60ee8'
  fn: owner()(address)
  is: '0xadea4080b6b3ca8cab081ce839b3693dbba8d480'
  says: the factory that may claim and add signers
  for:
  - evidence-2
- id: paused
  call: '0x602e476c70feef069f5ba1c1b1138d13f6f60ee8'
  fn: paused()(bool)
  is: false
  says: claims are not paused at the block
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-602e476c, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-30, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: LinkdropMastercopy (verified): claim links are checked by plain ecrecover against a stored signing
    key, the linkdrop master''s (a live account with no code); the master can add a new key with addSigner by a
    direct call, and can already cancel links: migration notice, INFORMATIONAL (PQ-17), down from the study''s LOW;
    impact liveness, since destroy sends the balance to the master. The refuter agreed. Reader: no correction.'
- who: "reader-30"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verifyLinkdropSignerSignature accepts only isLinkdropSigner (lines 1615-1616); master is a signer with no code; addSigner (line 887) is master- or factory-only; paused is false."
  claims: "a00a32d1244a4e68c5e2d1a8e7da88e8aaf9395c3f1592cab991d7b65c6bbccd"
related: []
---

## What happens

This linkdrop pays out ETH and tokens for claim links signed with ECDSA by a stored signing key; the linkdrop master's key is one. If that key's account takes real code, its links are refused; an EIP-7702 delegation keeps working. The master can add another key.

## Evidence

- [verifyLinkdropSignerSignature](https://etherscan.io/address/0x935233b6def3230b3c315516c35c092f18424762#code) recovers the link signature with ECDSA and accepts it only from a stored signing key.
- [addSigner](https://etherscan.io/address/0x935233b6def3230b3c315516c35c092f18424762#code) lets the linkdrop master or the factory add a signing key; the contract is not paused.

## Reviewer notes

### Mechanism

The address is a minimal clone of LinkdropMastercopy. claim (ERC-20), claimERC721 and claimERC1155 can be called only by the factory (onlyFactory) while not paused. Each runs checkClaimParams, which requires verifyLinkdropSignerSignature: ECDSA.recover of the link data (amounts, expiration, version, chainId, linkId, this address) must give an address with isLinkdropSigner set (lines 1615-1616; same in the ERC-721 and ERC-1155 variants). initialize marks the linkdropMaster as a signer (line 787). At the block the master 0xf92f4c77ab90b6e0ee2ccb24fa176d151c5ba9d0 is a signer, has no code and has sent 4 transactions; the factory owner 0xadea4080b6b3ca8cab081ce839b3693dbba8d480 is a contract. addSigner (master or factory) and removeSigner (master) change the signer set by direct call, with no signature. A second check requires the receiver to be signed by the link key itself (signer == linkId, line 940); link keys are fresh keys made for each link.

### Checks

- Header facts: this address alone, at block 26,438,999; 30 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with code: verifyLinkdropSignerSignature has none (lines 1615-1616).
- Ruled out: a rechecked signature that others rely on: the master can cancel a link, pause, or withdraw the ETH by direct call without migrating, so a receiver holding a link loses nothing that the master could not already take back.
- Ruled out: funds locked for the master: withdraw sends ETH with a 2,300-gas transfer (line 857), but destroy sends the balance to the master by selfdestruct (line 909), which needs no gas at the receiver.
- Ruled out: the link-key check (line 940): it compares with the link's own fresh key, not an account that would migrate.
- Ruled out: other signing keys added by addSigner: only event logs or storage of unknown keys would show them; the action covers any key the master relies on.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
