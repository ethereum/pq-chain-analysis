---
id: linkdropmastercopy-b35c53c8-rotate-signer-before-migrating
format: 2
title: Linkdrop claim links stop paying out if the signer key moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signing account moves to real code; its master can add a new signer key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb35c53c860f646231594a73946ecfd7907759009'
  name: LinkdropMastercopy
  code: verified
  code_url: https://etherscan.io/address/0x946526f799bc7aa81ffaf0db821375e7039a2adc#code
  proxy_of: '0x946526f799bc7aa81ffaf0db821375e7039a2adc'
  copies: 138
  family: e0dffb2cbd2043de9f45ab488bc043b9
  upgradeable: 'no'
  admin: '0xadea4080b6b3ca8cab081ce839b3693dbba8d480'
value:
  usd: 3140
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Add a new signer key with addSigner, and sign new links with it, before moving the master account to real
  code.
evidence_level: source
checks:
- id: sig
  source: '0x946526f799bc7aa81ffaf0db821375e7039a2adc'
  file: LinkdropMastercopy.sol
  lines:
  - 1594
  - 1595
  has: return isLinkdropSigner[signer];
  says: the ERC-20 claim's link signature is recovered with ECDSA and accepted only for a stored signer
  for:
  - evidence-1
  - justification
  - what
- id: recover
  source: '0x946526f799bc7aa81ffaf0db821375e7039a2adc'
  file: LinkdropMastercopy.sol
  line: 1594
  has: address signer = ECDSA.recover(prefixedHash, _signature);
  says: the link signer is recovered with ECDSA
  for:
  - evidence-1
- id: init
  source: '0x946526f799bc7aa81ffaf0db821375e7039a2adc'
  file: LinkdropMastercopy.sol
  line: 787
  has: isLinkdropSigner[linkdropMaster] = true;
  says: initialize makes the master a signer
  for:
  - what
- id: add
  source: '0x946526f799bc7aa81ffaf0db821375e7039a2adc'
  file: LinkdropMastercopy.sol
  lines:
  - 887
  - 889
  has: isLinkdropSigner[_linkdropSigner] = true;
  says: addSigner adds a signer key, callable by the master or the factory owner
  for:
  - action
  - evidence-2
  - justification
- id: onlymaster
  source: '0x946526f799bc7aa81ffaf0db821375e7039a2adc'
  file: LinkdropMastercopy.sol
  line: 800
  has: require (msg.sender == linkdropMaster || msg.sender == owner, "ONLY_LINKDROP_MASTER_OR_FACTORY");
  says: the master or the owner calls addSigner directly, without a signature
  for:
  - action
  - evidence-2
- id: withdraw
  source: '0x946526f799bc7aa81ffaf0db821375e7039a2adc'
  file: LinkdropMastercopy.sol
  line: 857
  has: linkdropMaster.transfer(address(this).balance);
  says: withdraw sends the ETH held to the master
  for:
  - whose
- id: destroy
  source: '0x946526f799bc7aa81ffaf0db821375e7039a2adc'
  file: LinkdropMastercopy.sol
  line: 909
  has: selfdestruct(linkdropMaster);
  says: destroy sends the ETH held to the master
  for:
  - whose
- id: master
  call: '0xb35c53c860f646231594a73946ecfd7907759009'
  fn: linkdropMaster()(address)
  args: []
  is: '0x7a59205733a593a184156f91085dc64ed050408f'
  says: the master account at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: mastersigner
  call: '0xb35c53c860f646231594a73946ecfd7907759009'
  fn: isLinkdropSigner(address)(bool)
  args:
  - '0x7a59205733a593a184156f91085dc64ed050408f'
  is: true
  says: the master is a signer at the block
  for:
  - evidence-2
  - what
- id: mastercode
  code: '0x7a59205733a593a184156f91085dc64ed050408f'
  is: empty
  says: the master account has no code at the block
  for:
  - action
  - evidence-2
  - what
- id: masternonce
  nonce: '0x7a59205733a593a184156f91085dc64ed050408f'
  is: 73
  says: the master account has sent 73 transactions
  for:
  - notes
- id: paused
  call: '0xb35c53c860f646231594a73946ecfd7907759009'
  fn: paused()(bool)
  args: []
  is: false
  says: the contract is not paused
  for:
  - notes
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xb35c53c860f646231594a73946ecfd7907759009'
  is: '1740001426000000000'
  says: the contract holds 1.74 ETH
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-b35c53c8, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-28, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kept as a migration notice (INFORMATIONAL, PQ-17; the old row''s LOW was lowered by the author).
    A Linkdrop mastercopy clone pays a claim only when ECDSA recovers a stored signer; the master 0x7a59...408f
    (no code) is that signer and can call addSigner and removeSigner directly. It holds 1.74 ETH of the master''s:
    withdraw pays with a 2,300-gas transfer but destroy also sends it out, so nothing is locked. The refuter agreed,
    with no objections.'
- who: "reader-28"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claims need ECDSA.recover to return a stored signer (LinkdropMastercopy.sol:1594-1595); the master, a code-less signer on the node, can call addSigner/removeSigner directly"
  claims: "d47d094a5789f5050a6e3668b7f0f80a7616507060f0201095925dcae5583a7c"
related: []
---

## What happens

This contract pays out claim links only when each link carries an ECDSA signature from a stored signer key, which starts as the campaign's master account. If that account moves to real code, its links stop working; an EIP-7702 delegation keeps working.

## Evidence

- The [verified code](https://etherscan.io/address/0x946526f799bc7aa81ffaf0db821375e7039a2adc#code) recovers the link signer with ECDSA and accepts it only if it is in the stored signer list.
- The [master account](https://etherscan.io/address/0x7a59205733a593a184156f91085dc64ed050408f) is a signer, has no code, and can add or remove signers by a direct call.

## Reviewer notes

### Mechanism

The address is a minimal clone of LinkdropMastercopy, initialized (version 3, chain 1, not paused). claim, claimERC721 and claimERC1155 call checkClaimParams*, which recovers the link signer's signature over the amounts, expiry, version, chain id, link id and this address with OpenZeppelin ECDSA (all gas forwarded to the precompile) and requires isLinkdropSigner[signer] (lines 1594-1595, 1353-1354, 1127-1128). initialize sets the master as a signer (line 787). addSigner (lines 887-889, master or factory owner) and removeSigner (lines 898-900, master only) change the set by direct calls, so the master keeps control after moving to real code. A second signature, from the one-time link key, must recover the link id (line 940); that key is fresh per link, not an account. At the block the master 0x7a59...408f has no code and nonce 73, and is a signer. The ETH held funds the master's links and is the master's: withdraw sends it to the master with a 2,300-gas transfer (line 857), and destroy self-destructs to the master (line 909), which sends ETH whatever the master's code.

### Checks

- Header facts: this address alone, at block 26,438,999; 138 addresses run this code.
- Ruled out: an ERC-1271 or code-size path for a signer with code: the three verify functions only compare the ECDSA-recovered address with the mapping.
- Ruled out: a fixed gas amount: OpenZeppelin ECDSA.recover calls the ecrecover builtin with all gas.
- Ruled out: locked ETH if the master moves to code that needs more than 2,300 gas: withdraw would fail, but destroy (line 909) self-destructs the balance to the master.
- Ruled out: the link key's own signature (line 940): it is a fresh key made per link, not an account that migrates.
- Ruled out: other copies: 137 other clones run this code with their own masters; this card covers this address only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
