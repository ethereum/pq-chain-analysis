---
id: pxnkap3-1dbf4abb-rotate-signer-before-migrating
format: 2
title: 'PXNKAP3: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Sold out, so signed mints are off. If the proxy is upgraded past the cap, a signer with real code breaks them.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1dbf4abb49c866a901137a803d794d0a15f74d0d'
  name: PXNKAP3
  code: verified
  code_url: https://etherscan.io/address/0x84a56bbff25a56928027e46994a67740613b7a91#code
  proxy_of: '0x84a56bbff25a56928027e46994a67740613b7a91'
  copies: 2
  family: 31efe6670cacb35846b7e8bb5f06c616
  upgradeable: 'yes'
  admin: '0xfa75afd1c0889c9d7934e080c4dd355dec2aca8b'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 59
impact: liveness
action: Replace the signer with setSignerAddress before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x84a56bbff25a56928027e46994a67740613b7a91'
  file: contracts/PXNKAP3.sol
  line: 311
  has: return signer == MessageHashUtils.toEthSignedMessageHash(messageHash).recover(sig.signature);
  says: _verifySig recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x84a56bbff25a56928027e46994a67740613b7a91'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x84a56bbff25a56928027e46994a67740613b7a91'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x84a56bbff25a56928027e46994a67740613b7a91'
  file: contracts/PXNKAP3.sol
  line: 194
  has: function setSignerAddress
  says: setSignerAddress changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0x6b2341bf6d8e7f914a1afee9fbdc7449f875f61f'
  is: empty
  says: the address recovered in the latest signature check on record has no code
  for:
  - action
  - evidence-3
  - justification
  - what
- id: guard-condition
  source: '0x84a56bbff25a56928027e46994a67740613b7a91'
  file: 'contracts/PXNKAP3.sol'
  line: 66
  has: 'if( _totalMinted() + sig.amount > maxSupply) revert SoldOut();'
  says: privateMint, the signed entry, reverts before the signature check when the mint would pass the cap
  for:
  - what
  - justification
  - notes
- id: guard-zero
  source: '0x84a56bbff25a56928027e46994a67740613b7a91'
  file: 'erc721a-upgradeable/contracts/ERC721AUpgradeable.sol'
  line: 688
  has: 'if (quantity == 0) revert MintZeroQuantity();'
  says: A mint of zero tokens reverts, so no amount gets through a full cap
  for:
  - what
  - notes
- id: guard-state
  call: '0x1dbf4abb49c866a901137a803d794d0a15f74d0d'
  fn: maxSupply()(uint256)
  is: 7333
  says: The cap is 7,333 at the block
  for:
  - what
  - evidence-2
  - justification
  - notes
- id: guard-minted
  call: '0x1dbf4abb49c866a901137a803d794d0a15f74d0d'
  fn: totalSupply()(uint256)
  is: 7333
  says: 7,333 tokens exist at the block, so the minted count has reached the cap
  for:
  - what
  - evidence-2
  - justification
  - notes
- id: guard-cap-lower
  source: '0x84a56bbff25a56928027e46994a67740613b7a91'
  file: 'contracts/PXNKAP3.sol'
  line: 152
  has: 'if (supply > maxSupply) revert NewSupplyHigherThenMaxSupply();'
  says: lowerMaxSupply, the only setter of the cap, can only lower it
  for:
  - what
  - notes
- id: guard-setter
  source: '0xfa75afd1c0889c9d7934e080c4dd355dec2aca8b'
  file: '@openzeppelin/contracts/proxy/transparent/ProxyAdmin.sol'
  lines:
  - 38
  - 42
  has: 'function upgradeAndCall( ITransparentUpgradeableProxy proxy, address implementation, bytes memory data ) public payable virtual onlyOwner {'
  says: The proxy admin's owner can upgrade the proxy with upgradeAndCall
  for:
  - what
  - evidence-2
  - justification
  - notes
- id: proxy-admin
  storage: '0x1dbf4abb49c866a901137a803d794d0a15f74d0d'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x000000000000000000000000fa75afd1c0889c9d7934e080c4dd355dec2aca8b'
  says: The proxy's admin (EIP-1967 admin slot) is that ProxyAdmin
  for:
  - what
  - notes
- id: owner
  call: '0xfa75afd1c0889c9d7934e080c4dd355dec2aca8b'
  fn: owner()(address)
  is: '0x9189cd0baa36db375588b55f3a5c772d1620f593'
  says: The ProxyAdmin's owner, who can reopen minting by an upgrade
  for:
  - what
  - evidence-2
  - justification
  - notes
- id: owner-code
  code: '0x9189cd0baa36db375588b55f3a5c772d1620f593'
  is: empty
  says: That owner has no code
  for:
  - notes
- id: owner-nonce
  nonce: '0x9189cd0baa36db375588b55f3a5c772d1620f593'
  is: 0
  says: That owner has never sent a transaction, so it is presumed live
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "fradamt-agent:01a25c0f-b79c, Claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: privateMint checks _totalMinted()+amount > maxSupply (line 66) before _verifySig (67); totalSupply = maxSupply = 7333 and lowerMaxSupply only lowers; the ProxyAdmin owner can upgrade"
  claims: "e124bc00bb652475fe6dea6e463f411bf1898878f5ca01f19d84d8085d4a93b3"
related: []
---

## What happens

PXNKAP3 checks the signer's ECDSA signature for private mints, but they are off: all 7,333 tokens of the cap are minted. The proxy admin's owner can upgrade the code; then a signer that takes real code breaks private mints. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [_verifySig](https://etherscan.io/address/0x84a56bbff25a56928027e46994a67740613b7a91#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSignerAddress](https://etherscan.io/address/0x84a56bbff25a56928027e46994a67740613b7a91#code) changes the signer (a role holder); [upgradeAndCall](https://etherscan.io/address/0xfa75afd1c0889c9d7934e080c4dd355dec2aca8b#code) upgrades the proxy (its owner). Private mints are off: 7,333 of 7,333 minted.
- The address recovered in its latest signature check on record is [0x6b23…f61f](https://etherscan.io/address/0x6b2341bf6d8e7f914a1afee9fbdc7449f875f61f), an account without code.

## Reviewer notes

### Mechanism

_verifySig (contracts/PXNKAP3.sol, line 309) recovers a signer on line 311 and tests it on line 311 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. setSignerAddress (contracts/PXNKAP3.sol, line 194) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: privateMint, the signed entry, reverts at line 66 before the signature check when the mint would pass maxSupply, and maxSupply and totalSupply are both 7,333, so the minted count (burns included) is at the cap; a zero-token mint reverts in ERC721A (line 688). lowerMaxSupply (line 152) can only lower the cap. The proxy's admin, a ProxyAdmin, lets its owner upgrade with upgradeAndCall (ProxyAdmin.sol lines 38-42); that owner is an account without code that has never sent a transaction, presumed live. The path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-10: the sweep's reading states the shut signed path and the way to reopen it; migration notice and rating stand.
