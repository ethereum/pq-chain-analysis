---
id: dmxhero-8918ba30-signed-shortcut-lost
format: 2
title: Signed common mint stops if the owner takes real code; direct mint stays
status: confirmed
severity: INFORMATIONAL
justification: Only the owner's signed mint vouchers are lost; the same owner can still mint the same token directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8918ba30e2e76b503e83d55eb08936b0f979eec4'
  name: DMXHero
  code: verified
  code_url: https://etherscan.io/address/0x0d8c2789d0c15e386e050ebaebdf059e38f921a3#code
  proxy_of: '0x0d8c2789d0c15e386e050ebaebdf059e38f921a3'
  copies: 1
  upgradeable: 'yes'
  admin: '0xbbaec6975de834231d2c92b2d1153c7df9b36129'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Mint with mintCompanyNFT from the owner account instead of signed vouchers once that account takes real
  code.
evidence_level: source
checks:
- id: signed-path
  source: '0x0d8c2789d0c15e386e050ebaebdf059e38f921a3'
  file: contracts/DMXHero.sol
  lines:
  - 141
  - 143
  has: recover(signature) == owner()
  says: mintCommonNFT recovers the voucher's signer with ECDSA and requires it to equal owner()
  for:
  - evidence-1
  - justification
  - what
- id: voucher-hash
  source: '0x0d8c2789d0c15e386e050ebaebdf059e38f921a3'
  file: contracts/DMXHero.sol
  line: 146
  has: require(eth_hash == keccak256(abi.encodePacked(nonce, recipient)), "incorrect hash");
  says: the signed hash covers the recipient and a per-recipient nonce
  for:
  - what
- id: mint-common
  source: '0x0d8c2789d0c15e386e050ebaebdf059e38f921a3'
  file: contracts/DMXHero.sol
  line: 150
  has: _completeCommonMint(recipient, 2, 0);
  says: the voucher mints a common token (type 2, store 0) to the recipient
  for:
  - what
- id: company-mint
  source: '0x0d8c2789d0c15e386e050ebaebdf059e38f921a3'
  file: contracts/DMXHero.sol
  lines:
  - 163
  - 165
  has: function mintCompanyNFT(address recipient, uint nft_type, uint hero_type) public onlyOwner
  says: mintCompanyNFT is a mint the owner makes itself, with no signature
  for:
  - action
  - evidence-2
  - what
- id: company-mint-call
  source: '0x0d8c2789d0c15e386e050ebaebdf059e38f921a3'
  file: contracts/DMXHero.sol
  line: 166
  has: _completeCommonMint(recipient,nft_type,hero_type);
  says: it calls the same internal mint the voucher path uses
  for:
  - action
  - evidence-2
  - justification
  - what
- id: transfer-ownership
  source: '0x0d8c2789d0c15e386e050ebaebdf059e38f921a3'
  file: '@openzeppelin/contracts-upgradeable/access/OwnableUpgradeable.sol'
  line: 74
  has: function transferOwnership(address newOwner) public virtual onlyOwner {
  says: the owner key can be replaced by the owner with transferOwnership
  for:
  - notes
- id: owner
  call: '0x8918ba30e2e76b503e83d55eb08936b0f979eec4'
  fn: owner()(address)
  is: '0xDe641233d801dAD0702767CA2C909890d7f1Ffed'
  says: the key a voucher must recover to is 0xDe64... at the block
  for:
  - action
  - evidence-3
  - justification
- id: owner-code
  code: '0xde641233d801dad0702767ca2c909890d7f1ffed'
  is: empty
  says: the owner account has no code at the block, so its signatures recover today
  for:
  - evidence-3
  - what
- id: owner-nonce
  nonce: '0xde641233d801dad0702767ca2c909890d7f1ffed'
  is: 427
  says: the owner is a live account that has sent 427 transactions
  for:
  - evidence-3
- id: no-recovery
  call: '0x8918ba30e2e76b503e83d55eb08936b0f979eec4'
  fn: mintCommonNFT(bytes32,bytes,uint256,address)()
  args:
  - '0x09dad212826582397d32a8398720f63362018b719fb73ca847b3a6ff0ed8e2ad'
  - '0x0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  - 1
  - '0x000000000000000000000000000000000000dEaD'
  from: '0x000000000000000000000000000000000000dEaD'
  reverts_with: 'ECDSA: invalid signature'
  says: a signature that recovers nothing reverts the voucher, as a signer with real code would
  for:
  - what
- id: voucher-accepted
  call: '0x8918ba30e2e76b503e83d55eb08936b0f979eec4'
  fn: mintCommonNFT(bytes32,bytes,uint256,address)()
  args:
  - '0x09dad212826582397d32a8398720f63362018b719fb73ca847b3a6ff0ed8e2ad'
  - '0x72e1b74fd8b7d50c70ae6f4bbfe99d751405393060f421622a4495b29eecb2d808d452f0bc5a7f1e0af7abe7c948f5af9da971923c550e08549393a900bc565d1b'
  - 1
  - '0x000000000000000000000000000000000000dEaD'
  from: '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf'
  override:
    '0x8918ba30e2e76b503e83d55eb08936b0f979eec4':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000097': '0x0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf'
  is: []
  says: 'with the owner slot set to the key that signed, the same voucher mints: the check is the recovery against
    owner() alone'
  for:
  - evidence-2
  - what
- id: rejected-other-owner
  call: '0x8918ba30e2e76b503e83d55eb08936b0f979eec4'
  fn: mintCommonNFT(bytes32,bytes,uint256,address)()
  args:
  - '0x09dad212826582397d32a8398720f63362018b719fb73ca847b3a6ff0ed8e2ad'
  - '0x72e1b74fd8b7d50c70ae6f4bbfe99d751405393060f421622a4495b29eecb2d808d452f0bc5a7f1e0af7abe7c948f5af9da971923c550e08549393a900bc565d1b'
  - 1
  - '0x000000000000000000000000000000000000dEaD'
  from: '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf'
  override:
    '0x8918ba30e2e76b503e83d55eb08936b0f979eec4':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000097': '0x000000000000000000000000000000000000000000000000000000000000dead'
  reverts: true
  says: with a different owner written in the slot the same voucher is refused, so nothing else accepts it
  for:
  - notes
- id: impl-slot
  storage: '0x8918ba30e2e76b503e83d55eb08936b0f979eec4'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000000d8c2789d0c15e386e050ebaebdf059e38f921a3'
  says: the proxy runs the verified code at 0x0d8c2789
  for:
  - notes
- id: admin-slot
  storage: '0x8918ba30e2e76b503e83d55eb08936b0f979eec4'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x000000000000000000000000bbaec6975de834231d2c92b2d1153c7df9b36129'
  says: the proxy's admin is the ProxyAdmin 0xbbaec6...
  for:
  - notes
- id: admin-owner
  call: '0xbbaec6975de834231d2c92b2d1153c7df9b36129'
  fn: owner()(address)
  is: '0xDe641233d801dAD0702767CA2C909890d7f1Ffed'
  says: the ProxyAdmin is owned by the same account as the proxy's owner key
  for:
  - notes
- id: admin-code
  code: '0xbbaec6975de834231d2c92b2d1153c7df9b36129'
  is: contract
  bytes: 1891
  says: the admin is a contract, the ProxyAdmin, not the owner key
  for:
  - notes
- id: admin-blocked
  call: '0x8918ba30e2e76b503e83d55eb08936b0f979eec4'
  fn: owner()(address)
  from: '0xbbaec6975de834231d2c92b2d1153c7df9b36129'
  reverts_with: admin cannot fallback to proxy target
  says: the admin cannot call the implementation's functions through the proxy
  for:
  - notes
- id: owner-slot
  storage: '0x8918ba30e2e76b503e83d55eb08936b0f979eec4'
  slot: '0x0000000000000000000000000000000000000000000000000000000000000097'
  is: '0x000000000000000000000000de641233d801dad0702767ca2c909890d7f1ffed'
  says: the owner key the voucher is compared with lives in storage slot 0x97 of the proxy
  for:
  - notes
- id: initialized
  storage: '0x8918ba30e2e76b503e83d55eb08936b0f979eec4'
  slot: '0x00'
  is: 1
  says: the proxy's one-time setup ran, so the collection behind it is the live one
  for:
  - notes
- id: total-supply
  call: '0x8918ba30e2e76b503e83d55eb08936b0f979eec4'
  fn: totalSupply()(uint32)
  is: 21565
  says: 21,565 tokens are minted, so the collection is live
  for:
  - what
- id: common-supply
  call: '0x8918ba30e2e76b503e83d55eb08936b0f979eec4'
  fn: commonSupply()(uint32)
  is: 11138
  says: 11,138 common tokens are minted
  for:
  - notes
- id: genesis-supply
  call: '0x8918ba30e2e76b503e83d55eb08936b0f979eec4'
  fn: genesisSupply()(uint32)
  is: 10000
  says: genesis minting is at its cap of 10,000
  for:
  - notes
- id: no-pause
  selector: '0x0d8c2789d0c15e386e050ebaebdf059e38f921a3'
  fn: paused()
  absent: true
  says: the code has no pause entry, so nothing shuts the mint at the block
  for:
  - what
- id: mint-selector
  selector: '0x0d8c2789d0c15e386e050ebaebdf059e38f921a3'
  fn: mintCommonNFT(bytes32,bytes,uint256,address)
  says: the code that runs has the voucher mint entry
  for:
  - notes
- id: no-1271
  bytecode: '0x0d8c2789d0c15e386e050ebaebdf059e38f921a3'
  has: 1626ba7e
  absent: true
  says: the ERC-1271 isValidSignature selector is not in the runtime code
  for:
  - evidence-1
- id: no-1271-legacy
  bytecode: '0x0d8c2789d0c15e386e050ebaebdf059e38f921a3'
  has: 20c13b0b
  absent: true
  says: the legacy isValidSignature selector is not in the runtime code either
  for:
  - evidence-1
- id: gas
  bytecode: '0x0d8c2789d0c15e386e050ebaebdf059e38f921a3'
  has: 6020604051602081039080840390855afa
  says: the precompile call is a STATICCALL given GAS, all remaining gas, not a fixed amount
  for:
  - notes
- id: ecdsa-builtin
  source: '0x0d8c2789d0c15e386e050ebaebdf059e38f921a3'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 152
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is the ecrecover builtin, which reverts when nothing comes back
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-8918ba30, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-70, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: DMXHero proxy 0x8918ba30 (2,112 bytes, EIP-1967 proxy to 0x0d8c2789, admin ProxyAdmin 0xbbaec6...):
    mintCommonNFT recovers with ECDSA and requires the recovered address to equal owner(), a stored key transferOwnership
    can replace, but mintCompanyNFT (onlyOwner) mints the same common NFT to the same kind of recipient, so the
    owner keeps the act by a direct call once its account has real code. Moved from PQ-17 to PQ-19, INFORMATIONAL:
    the voucher path is lost, the direct mint stays, and neither ERC-1271 selector is present. Fix: tell the owner
    to mint with mintCompanyNFT directly after migrating. The refuter agreed, and confirmed a contract as owner
    passes onlyOwner and mints.'
- who: "reader-70"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The checks re-run: the proxy's implementation and admin slots, the owner and its empty code, the source lines for mintCommonNFT's ECDSA comparison with owner() and for mintCompanyNFT's onlyOwner direct twin, a voucher accepted only under the owner override, the ECDSA zero-recovery revert, both ERC-1271 selectors absent, the supply counters, and the all-gas precompile call. PQ-19 INFORMATIONAL follows: the signed voucher is lost by the owner's own migration and the direct mint stays."
  claims: "e9a787039b76d2441172ead1ee303b7b48048df1477bbd02d10c8fedae2793b6"
related: []
---

## What happens

A common token mints to a recipient on a voucher the owner signs with ECDSA; the collection is live. If the owner's account takes real code, mintCommonNFT refuses every voucher. The owner can still mint the same token directly with mintCompanyNFT; an EIP-7702 delegation keeps vouchers working.

## Evidence

- [mintCommonNFT](https://etherscan.io/address/0x0d8c2789d0c15e386e050ebaebdf059e38f921a3#code) recovers the voucher's signer with ECDSA and accepts only the owner; the account is never asked.
- [mintCompanyNFT](https://etherscan.io/address/0x0d8c2789d0c15e386e050ebaebdf059e38f921a3#code) mints the same common token to any recipient on the owner's own call, with no signature.
- The owner [0xDe64…1Ffed](https://etherscan.io/address/0xDe641233d801dAD0702767CA2C909890d7f1Ffed) has no code at the block and has sent 427 transactions.

## Reviewer notes

### Mechanism

mintCommonNFT (DMXHero.sol 141-152) requires the signature over keccak256(abi.encodePacked(nonce, recipient)) (146) to recover, through OpenZeppelin's ECDSA (143), to owner(); the per-recipient nonce follows (147-149) and the call mints a common token with _completeCommonMint(recipient, 2, 0) (150). The owner is OwnableUpgradeable's _owner in the proxy's storage slot 0x97 (0xDe641233d801dAD0702767CA2C909890d7f1Ffed), written by initialize (53-60) and replaceable with transferOwnership. mintCompanyNFT (163-167) is onlyOwner and calls the same _completeCommonMint(recipient, nft_type, hero_type) (166), so the owner can mint the same common token with no signature. No function asks the signer through ERC-1271. The address is a transparent proxy: the implementation slot holds 0x0d8c2789 (the verified code), the admin slot holds the ProxyAdmin 0xbbaec6..., owned by the same 0xDe64 account; the admin can replace the implementation but cannot fall back to it (TransparentUpgradeableProxy 116-119), so it cannot call transferOwnership through the proxy. The collection is live: 21,565 tokens, 11,138 common.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path for a signer with real code: neither isValidSignature selector is in the runtime code, and mintCommonNFT compares only the ECDSA recovery with owner().
- Ruled out: The owner unset or already an account with real code: owner() is 0xDe641233d801dAD0702767CA2C909890d7f1Ffed, no code, nonce 427 at the block, so its signatures recover today.
- Ruled out: A closed or dormant voucher path: the collection is live (21,565 tokens, 11,138 common), the code has no pause, and a voucher signed by a key written into the owner slot mints in a simulated read.
- Ruled out: PQ-17 instead of PQ-19: the owner's own direct mint (mintCompanyNFT, onlyOwner) does the same act, so a migrated owner loses only the signed shortcut (patterns.md, choosing between patterns, step 3; the review moved the TokenERC20 card the same way).
- Ruled out: PQ-15: the voucher is checked in the call that uses it, so nothing another party relied on is re-checked later.
- Ruled out: A fixed gas amount on the recovery: the precompile call is a STATICCALL given GAS, all remaining gas, so the higher recovery price cannot make it fail; not a gas finding.
- Ruled out: The proxy admin: it can replace the implementation but cannot call the implementation's functions through the proxy (the transparent proxy refuses admin fallback), so it cannot change the owner key.
- Ruled out: Copies: this address alone runs this code (copies 1); the implementation 0x0d8c2789 is not in use on its own and its row was removed in review.
- Ruled out: A real transaction to replay: the dossier's scan and use blocks are empty, so none is cited.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
