---
id: quokka-kids-storefront-daabb76d-rotate-signer-before-migrating
format: 2
title: Quokka Kids mint signer must be replaced before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Signed mints stop if the signer key's account takes real code; the owner can set a new signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xdaabb76d7d5f88f8734828d5cbbdd0bf5f522ca8'
  name: QUOKKA_KIDS_STOREFRONT
  label: 'deployed by Tribe Quokka: Deployer'
  code: verified
  code_url: https://etherscan.io/address/0xdaabb76d7d5f88f8734828d5cbbdd0bf5f522ca8#code
  copies: 1
  upgradeable: 'no'
  admin: '0x2e1be603c693839ce29a6ff48de5cdd2da017699'
value:
  usd: 4872
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Set new signers with setSignerAddress before the current signer's account moves to real code.
evidence_level: source
checks:
- id: wl
  source: '0xdaabb76d7d5f88f8734828d5cbbdd0bf5f522ca8'
  file: contracts/QUOKKA_KIDS_STOREFRONT.sol
  lines:
  - 137
  - 139
  has: require(claimSigner == freemintSigner
  says: whitelistMint recovers the signer with ECDSA and requires the stored freemintSigner
  for:
  - evidence-1
  - justification
  - what
- id: par
  source: '0xdaabb76d7d5f88f8734828d5cbbdd0bf5f522ca8'
  file: contracts/QUOKKA_KIDS_STOREFRONT.sol
  lines:
  - 203
  - 204
  has: require(claimSigner == parentingSigner
  says: parent recovers the signer with ECDSA and requires the stored parentingSigner
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0xdaabb76d7d5f88f8734828d5cbbdd0bf5f522ca8'
  file: contracts/QUOKKA_KIDS_STOREFRONT.sol
  lines:
  - 90
  - 93
  has: function setSignerAddress(address parentingSigner_, address freemintSigner_) public onlyOwner
  says: the owner can replace both signer keys
  for:
  - action
  - evidence-2
  - justification
- id: owner
  call: '0xdaabb76d7d5f88f8734828d5cbbdd0bf5f522ca8'
  fn: owner()(address)
  is: '0x2e1be603c693839ce29a6ff48de5cdd2da017699'
  says: the owner is set
  for:
  - action
  - evidence-2
  - justification
- id: ownerlive
  nonce: '0x2e1be603c693839ce29a6ff48de5cdd2da017699'
  min: 131
  says: the owner account has sent transactions
  for:
  - action
  - evidence-2
- id: signer1
  call: '0xdaabb76d7d5f88f8734828d5cbbdd0bf5f522ca8'
  fn: freemintSigner()(address)
  is: '0x3df6f92097b349f30d31315a7453821f14998f3e'
  says: the allowlist signer is set
  for:
  - what
- id: signer2
  call: '0xdaabb76d7d5f88f8734828d5cbbdd0bf5f522ca8'
  fn: parentingSigner()(address)
  is: '0x3df6f92097b349f30d31315a7453821f14998f3e'
  says: the parenting signer is the same key
  for:
  - what
- id: signernocode
  code: '0x3df6f92097b349f30d31315a7453821f14998f3e'
  is: empty
  says: the signer key's account has no code today
  for:
  - what
- id: release
  source: '0xdaabb76d7d5f88f8734828d5cbbdd0bf5f522ca8'
  file: contracts/QUOKKA_KIDS_STOREFRONT.sol
  lines:
  - 103
  - 107
  has: payout.transfer(amount);
  says: the ETH held is sale proceeds paid out to the team's payout address
  for:
  - whose
- id: payout
  call: '0xdaabb76d7d5f88f8734828d5cbbdd0bf5f522ca8'
  fn: payout()(address)
  is: '0x6a4813082c2f6598b01698b222c5b1414fe77ef6'
  says: the payout address is set
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-daabb76d, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-29, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: QUOKKA_KIDS_STOREFRONT (verified): signed mints need the stored signer (0x3df6...8f3e, plain),
    which the live owner (131 sent) can replace with setSignerAddress; the minting contract 0x4011...ad19 still
    accepts this storefront (minter() true; mint from it succeeds at the block). Re-rated from LOW to INFORMATIONAL
    PQ-17; no calls in 90 days; the 2.7 ETH is sale proceeds paid only to the payout address (whose operator). The
    refuter agreed.'
- who: "reader-29"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Source checks show whitelistMint and parent require a recovered ECDSA signer equal to the stored key (no code today), replaceable by the live owner via setSignerAddress; a PQ-17 migration notice rated INFORMATIONAL with liveness impact follows the rules."
  claims: "8b21a15432c8ebe5611ac48c2a32674140727a5025861d00440b4cf464df1cf7"
related: []
---

## What happens

This storefront mints Quokka Kids for allowlisted buyers and for parent pairs only when a stored signer key signed the request. If that key's account takes real code, these mints are refused; an EIP-7702 delegation keeps working.

## Evidence

- [whitelistMint and parent](https://etherscan.io/address/0xdaabb76d7d5f88f8734828d5cbbdd0bf5f522ca8#code) recover the signature with ECDSA and require it to be the stored signer.
- [setSignerAddress](https://etherscan.io/address/0xdaabb76d7d5f88f8734828d5cbbdd0bf5f522ca8#code) lets the owner replace both signer keys.

## Reviewer notes

### Mechanism

whitelistMint (lines 125-148) and parent (lines 196-239) hash the request, recover the signer with OpenZeppelin ECDSA (all gas to ecrecover) and require freemintSigner or parentingSigner, both 0x3df6...8f3e at the block, an address with no code. setSignerAddress (lines 90-93, onlyOwner) replaces both; the owner 0x2e1b...7699 has no code and has sent 131 transactions. The dossier's public table shows 340 recoveries of that signer up to block 19,664,566 and no calls in the 90 days to the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271: neither function asks the signer's code (lines 137-139, 203-204).
- Ruled out: Fixed gas: ECDSA.recover calls ecrecover with all gas (ECDSA.sol line 157).
- Ruled out: Direct path: publicSale mints for ETH without a signature, and the owner's airdrop mints without one; the free allowlist and parenting mints have no unsigned path for buyers.
- Ruled out: Path closed: no end time; the owner is a live account and the signer is set.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
