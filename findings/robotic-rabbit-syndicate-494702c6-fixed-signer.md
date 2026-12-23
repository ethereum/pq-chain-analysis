---
id: robotic-rabbit-syndicate-494702c6-fixed-signer
format: 2
title: Robotic Rabbit game mints stop if the validator key's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the fixed validator key moves its account to real code; the key is a constant nobody
  can replace.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x494702c6317f049dfef9235d29d5a5fb62fd271a'
  name: Robotic_Rabbit_Syndicate
  code: verified
  code_url: https://etherscan.io/address/0x494702c6317f049dfef9235d29d5a5fb62fd271a#code
  copies: 1
  upgradeable: 'no'
  admin: '0x009e56e2f4521f93fced5c3e287f066f17ec97f7'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Keep the validator key's account free of real code, or move game mints to a new contract with a replaceable
  validator first.
evidence_level: source
checks:
- id: ecr
  source: '0x494702c6317f049dfef9235d29d5a5fb62fd271a'
  file: Robotic_Rabbit_Syndicate.sol
  line: 3026
  has: return (ecrecover(digest, v, r, s), ecrecover(digest, v_v, v_r, v_s));
  says: verify recovers the caller's and the validator's signatures with plain ecrecover
  for:
  - what
- id: caller
  source: '0x494702c6317f049dfef9235d29d5a5fb62fd271a'
  file: Robotic_Rabbit_Syndicate.sol
  line: 2894
  has: require(msg.sender == signer, "Invalid caller");
  says: the first recovered signer must be the caller, who sends the mint
  for:
  - what
- id: cmp
  source: '0x494702c6317f049dfef9235d29d5a5fb62fd271a'
  file: Robotic_Rabbit_Syndicate.sol
  line: 2895
  has: require(validateWallet == validateSinger, "Invalid validate signature");
  says: the second recovered signer must equal validateWallet, else the mint reverts
  for:
  - action
  - evidence-1
  - justification
  - what
- id: const
  source: '0x494702c6317f049dfef9235d29d5a5fb62fd271a'
  file: Robotic_Rabbit_Syndicate.sol
  line: 2723
  has: address public constant validateWallet = 0x544D03809749aC19EbcAD183eA43eC677680F1a9;
  says: the validator key is a constant in the code
  for:
  - action
  - evidence-1
  - justification
  - what
- id: mintline
  source: '0x494702c6317f049dfef9235d29d5a5fb62fd271a'
  file: Robotic_Rabbit_Syndicate.sol
  lines:
  - 2897
  - 2899
  has: internalMint(msg.sender, mintQty);
  says: a passing game mint takes the game price and mints NFTs to the caller
  for:
  - what
- id: vw
  call: '0x494702c6317f049dfef9235d29d5a5fb62fd271a'
  fn: validateWallet()(address)
  is: '0x544D03809749aC19EbcAD183eA43eC677680F1a9'
  says: the deployed code's validator address
  for:
  - evidence-1
- id: vwcode
  code: '0x544d03809749ac19ebcad183ea43ec677680f1a9'
  is: delegation
  target: '0x0727ca41efc85f75cef26ee48f825893b4836786'
  says: the validator account holds an EIP-7702 delegation, not real code, so it still recovers
  for:
  - justification
- id: gameon
  call: '0x494702c6317f049dfef9235d29d5a5fb62fd271a'
  fn: isGameMintActive()(bool)
  is: 'true'
  says: game minting is on at the block
  for:
  - evidence-2
  - what
- id: mintoff
  call: '0x494702c6317f049dfef9235d29d5a5fb62fd271a'
  fn: isMintActive()(bool)
  is: 'false'
  says: the fixed-price sale is paused at the block
  for:
  - evidence-2
- id: airdrop
  source: '0x494702c6317f049dfef9235d29d5a5fb62fd271a'
  file: Robotic_Rabbit_Syndicate.sol
  lines:
  - 2948
  - 2954
  has: function airdropNFT(address[] calldata userAddress) external onlyOwner {
  says: the owner can mint NFTs to any addresses without a signature
  for:
  - what
- id: owner
  call: '0x494702c6317f049dfef9235d29d5a5fb62fd271a'
  fn: owner()(address)
  is: '0x009e56e2F4521F93fced5c3E287f066f17Ec97f7'
  says: the owner at the block
  for:
  - what
- id: ownernonce
  nonce: '0x009e56e2f4521f93fced5c3e287f066f17ec97f7'
  min: 773
  says: the owner is an account that has sent transactions
  for:
  - what
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-494702c6, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-193, the reader who settled the row
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Robotic Rabbit Syndicate: mintForGame accepts only vouchers signed by validateWallet, a constant
    with no setter; the validator account holds only an EIP-7702 delegation, so it recovers today; buyers send mintForGame.
    PQ-17 INFORMATIONAL with unfixed: third-party under the owner''s PQ-17 ruling of 2026-12-19 (not PQ-15: buyers
    pay only inside the call that reverts, and the owner can pause game mints). Refuter agrees; no corrections.'
- who: "reader-193"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check re-ran ok at the block, the header facts match the tool and no other card covers this address and pattern. Robotic Rabbit Syndicate: mintForGame accepts only vouchers signed by validateWallet, a constant with no setter; the validator account holds only an EIP-7702 delegation, so it recovers today; buyers send mintForGame. PQ-17 INFORMATIONAL with unfixed: third-party under the owner's PQ-17 ruling of 2026-12-19 (not PQ-15: buyers pay only inside the call that reverts, and the owner can pause game mints). Refuter agrees; no corrections."
  claims: "f021aec1334e9aa219a3359448c93c7218de3feb869b7da06b1e662013e21f85"
related: []
---

## What happens

Robotic Rabbit Syndicate mints NFTs at a game price when a voucher is signed by one validator key fixed in its code. Game minting is open at the block. If that key's account takes real code, every voucher fails; buyers who submit them cannot make it vouch. The owner can still airdrop NFTs.

## Evidence

- [mintForGame](https://etherscan.io/address/0x494702c6317f049dfef9235d29d5a5fb62fd271a#code) requires the second recovered signer to equal the constant validateWallet, which no function changes.
- [The contract](https://etherscan.io/address/0x494702c6317f049dfef9235d29d5a5fb62fd271a#readContract) has game minting on and the fixed-price sale paused at the block.

## Reviewer notes

### Mechanism

mintForGame (lines 2887-2901) calls verify (lines 2992-3027), which builds an EIP-712 digest of (mintQuantity, mintMode, mintTimestamp, buyer) and recovers two signatures with ecrecover (line 3026). The first recovered address must equal msg.sender (line 2894); the second must equal validateWallet (line 2895), a constant at line 2723 (0x544d...f1a9) with no setter. On success the payment goes to funderWallet (line 2898) and NFTs are minted to msg.sender (line 2899). The validator signs the voucher off chain; the buyer submits it and pays in the same call. Under EIP-8151 a validator account with real code recovers nothing and every game mint reverts. Under the amended text only the validator's own code can vouch, and the buyer who sends the call cannot make it do so: not covered. The caller's own signature is covered (the sender can vouch for itself). The contract is not upgradeable; the owner (an EOA with nonce 773) can airdropNFT or ownerMint without a signature, and toggleMintSale can open the fixed-price mint(), which checks no signature.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for the validator: verify uses plain ecrecover only (line 3026).
- Ruled out: the validator already holding real code: its account holds an EIP-7702 delegation to 0x0727ca41efc85f75cef26ee48f825893b4836786, which EIP-8151 still recovers.
- Ruled out: the game path being closed: isGameMintActive is true, and 1,791 of 3,333 NFTs are minted.
- Ruled out: a rated voucher finding: the voucher is checked in the same call that pays and mints; the buyer has paid nothing before, so nothing it relied on is lost.
- Ruled out: a fixed gas amount: ecrecover is called through Solidity with all gas.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
