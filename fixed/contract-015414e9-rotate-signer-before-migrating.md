---
id: contract-015414e9-rotate-signer-before-migrating
format: 2
title: NFT pool's rarity signer must be replaced before it moves to real code
status: candidate
severity: INFORMATIONAL
justification: Works until the rarity signer moves to real code; the factory owner can allow a new signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x015414e9d45a2c61a350c2c256c03ae9704d0518'
  code: bytecode
  code_url: https://etherscan.io/address/0x015414e9d45a2c61a350c2c256c03ae9704d0518#code
  proxy_of: '0x0a4de0a26e049b24bc311b6364ccd0270d2c154c'
  copies: 24
  family: 71c30f919a3c2a502b4e12d419cfc64d
  upgradeable: 'no'
value:
  usd: 6
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Allow a new rarity signer with setSignerAllowed on the factory before the current signer's account moves
  to real code.
evidence_level: bytecode
checks:
- id: recover
  bytecode: '0x0a4de0a26e049b24bc311b6364ccd0270d2c154c'
  has: 60019060a0016020604051602081039080840390855afa
  says: the pool code calls the ecrecover precompile (address 1) forwarding all gas
  for:
  - evidence-1
  - justification
  - what
- id: allowlist
  bytecode: '0x0a4de0a26e049b24bc311b6364ccd0270d2c154c'
  has: 7f0000000000000000000000007431572a2991b632324676c31f7effb2af2b299e90911690635f38d2da
  says: the recovered address is passed to signerAllowed(address) on the fixed factory address
  for:
  - evidence-1
  - justification
  - what
- id: rarity-error
  bytecode: '0x0a4de0a26e049b24bc311b6364ccd0270d2c154c'
  has: 5665726966696564204e465420726172697479206572726f72
  says: a signer the factory does not allow makes the call revert with 'Verified NFT rarity error'
  for:
  - evidence-1
  - what
- id: factory
  call: '0x015414e9d45a2c61a350c2c256c03ae9704d0518'
  fn: factory()(address)
  is: '0x7431572a2991b632324676c31f7effb2af2b299e'
  says: this pool's factory is 0x7431572a
  for:
  - what
- id: template
  call: '0x7431572a2991b632324676c31f7effb2af2b299e'
  fn: poolTemplate()(address)
  is: '0x0a4de0a26e049b24bc311b6364ccd0270d2c154c'
  says: the factory's pool template is the code this clone runs
  for:
  - notes
- id: nft
  call: '0x015414e9d45a2c61a350c2c256c03ae9704d0518'
  fn: nft()(address)
  is: '0x8a2b94860e34f6fdd2bb76ee881b280598f759e2'
  says: the pool trades the LinksDAO Champions collection
  for:
  - what
- id: nft-name
  call: '0x8a2b94860e34f6fdd2bb76ee881b280598f759e2'
  fn: name()(string)
  is: LinksDAO Champions
  says: the collection is named LinksDAO Champions
  for:
  - what
- id: nft-held
  call: '0x8a2b94860e34f6fdd2bb76ee881b280598f759e2'
  fn: balanceOf(address)(uint256)
  args:
  - '0x015414e9d45a2c61a350c2c256c03ae9704d0518'
  is: 2
  says: the pool holds 2 NFTs of the collection
  for:
  - what
  - whose
- id: eth-held
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x015414e9d45a2c61a350c2c256c03ae9704d0518'
  is: 3302448979591839
  says: the pool holds about 0.0033 ETH
  for:
  - whose
- id: lps
  call: '0x015414e9d45a2c61a350c2c256c03ae9704d0518'
  fn: getAllLiquidityProviders()(address[])
  is:
  - '0xd5782f34b089461f199c7e36057024cc903f7943'
  says: one liquidity provider, not the factory owner, supplied the pool's assets
  for:
  - whose
- id: signer-allowed
  call: '0x7431572a2991b632324676c31f7effb2af2b299e'
  fn: signerAllowed(address)(bool)
  args:
  - '0x9743e12003f02e5cba390e255d20814867377e90'
  is: true
  says: the signer seen in real recoveries is allowed at the block
  for:
  - action
- id: signer-code
  code: '0x9743e12003f02e5cba390e255d20814867377e90'
  is: empty
  says: the allowed signer has no code today, so its signatures still recover
  for:
  - what
- id: setter
  bytecode: '0x7431572a2991b632324676c31f7effb2af2b299e'
  has: 5b610da0610ed2565b6001600160a01b038216610dc65760405162461bcd60e51b81526004016104c2906111d6565b6001600160a01b038216600081815260096020908152604091829020805460ff1916851515908117909155
  says: setSignerAllowed runs the owner check, then writes the signer's allowed flag in mapping slot 9
  for:
  - action
  - evidence-2
  - justification
- id: slot
  storage: '0x7431572a2991b632324676c31f7effb2af2b299e'
  slot: '0xdb40e28a68bf9e042fe17eb2bb1403f2697c9953942b2a5aa96e2eb50d408b6e'
  is: 1
  says: slot 9's entry for the signer is the flag that signerAllowed reads
  for:
  - notes
- id: only-owner
  bytecode: '0x7431572a2991b632324676c31f7effb2af2b299e'
  has: 5b6000546001600160a01b03163314610a4857
  says: the setter's guard requires the caller to be the owner stored in slot 0
  for:
  - action
  - evidence-2
  - justification
- id: owner
  call: '0x7431572a2991b632324676c31f7effb2af2b299e'
  fn: owner()(address)
  is: '0x4361ac866a8ec02dcbcd35b6d5a90614c7e57a64'
  says: the factory owner is 0x4361ac86
  for:
  - action
  - evidence-2
  - justification
  - whose
- id: owner-live
  nonce: '0x4361ac866a8ec02dcbcd35b6d5a90614c7e57a64'
  min: 65
  says: the owner is an account that has sent transactions
  for:
  - action
  - justification
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-015414e9, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-36, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: An NFT pool clone that accepts rarity data only from a signer its factory allows; the factory
    owner, a live key, can allow another with setSignerAllowed: INFORMATIONAL under PQ-17 (was LOW). Read from bytecode,
    so a candidate. Refuter agreed; no reader corrections.'
- who: "reader-36"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 17 checks hold at block 26438999: the template recovers via ecrecover, gates on factory signerAllowed, and owner-only setSignerAllowed (live EOA owner) can rotate the signer"
  claims: "6977b963364210fdaf3237de2b0a3cb5b81c37c684024188e4f79ac10c327a08"
related: []
---

## What happens

This pool holds 2 LinksDAO Champions NFTs and accepts NFT rarity data only when its signer, recovered with ECDSA, is allowed by the pool factory. If that signer moves its account to real code, these calls revert; an EIP-7702 delegation keeps working.

## Evidence

- The [pool code](https://etherscan.io/address/0x0a4de0a26e049b24bc311b6364ccd0270d2c154c#code) recovers the rarity signer and asks the factory's signerAllowed, reverting if it is not allowed.
- The [factory](https://etherscan.io/address/0x7431572a2991b632324676c31f7effb2af2b299e#code) lets its owner change allowed signers with setSignerAllowed.

## Reviewer notes

### Mechanism

The address is a minimal clone of 0x0a4de0a2 (unverified), the factory's poolTemplate. An internal check (from 0x2773) validates rarity data: the NFT address, an expiry, then (0x349a) hashes the data and recovers the signer with OpenZeppelin ECDSA (0x386f, all gas forwarded, a failed recovery reverts 'ECDSA: invalid signature'), and calls signerAllowed(recovered) on the immutable factory 0x7431572a; false reverts 'Verified NFT rarity error'. The check is reached from four external functions (selectors 0x0d217d3b, 0x1e1d4b0e, 0xcc27ebf5, 0xfa4668c4), which carry liquidity and swap strings. The factory stores allowed signers in mapping slot 9; setSignerAllowed(address,bool) writes it behind an onlyOwner check against slot 0, owner 0x4361ac86 (an EOA with nonce 65). The only recovered signer seen, 0x9743e120, is allowed, has no code and has never sent a transaction.

### Checks

- Header facts: this address alone, at block 26,438,999; 24 addresses run this code.
- Ruled out: an ERC-1271 or code-size branch for a signer with code: the recovery is OpenZeppelin's ECDSA and the result goes straight to signerAllowed (0x3509-0x35c1).
- Ruled out: a fixed gas amount for the recovery: the precompile call forwards all gas (GAS before STATICCALL at 0x3911).
- Ruled out: unused implementation: this address is an initialized pool with its own NFT, a liquidity provider and holdings.
- Ruled out: the signer already holding code: 0x9743e120 has no code at the block.
- Ruled out: the 23 other clones of this code have their own state and are not judged here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
