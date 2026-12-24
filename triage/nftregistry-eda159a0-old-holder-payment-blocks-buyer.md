---
id: nftregistry-eda159a0-old-holder-payment-blocks-buyer
format: 2
title: "New NFT owners can't register if the old one's account takes real code"
status: candidate
severity: INFORMATIONAL
justification: "If the last registrant's account takes code, the NFT's new owner can't register it and earns nothing on it."
category: migration-notice
pattern: PQ-42
study:
as_of: 2026-12-23
block: 26690000
contract:
  address: "0xeda159a0339826c96c30d39a1be8588d82212395"
  name: "NFTRegistry"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xeda159a0339826c96c30d39a1be8588d82212395#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 3577
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: "Credit the old owner's rewards for it to collect, in a new version; old owners should collect before taking real code."
evidence_level: source
checks:
- id: "pay"
  source: "0xeda159a0339826c96c30d39a1be8588d82212395"
  file: "XengameV2Live/NFTregistry.sol"
  line: 114
  has: "previousOwnerpay.transfer(previousRewardAmount);"
  says: "the previous registrant is paid by a transfer, which passes 2,300 gas and reverts when it fails"
  for:
  - what
  - evidence-1
  - justification
  - action
- id: "needs-owner"
  source: "0xeda159a0339826c96c30d39a1be8588d82212395"
  file: "XengameV2Live/NFTregistry.sol"
  line: 80
  has: "require(IXENNFTContract(nftContractAddress).ownerOf(tokenId) == player, \"You don't own this NFT.\");"
  says: "only the NFT's present owner can register it"
  for:
  - what
  - notes
- id: "registrant"
  call: "0xeda159a0339826c96c30d39a1be8588d82212395"
  fn: "currentHolder(uint256)(address)"
  args: [4]
  is: "0xdc5998461a204a0bdca371e2051d6dc613a2b2f0"
  says: "NFT 4 is registered to an earlier owner"
  for:
  - evidence-2
  - what
- id: "nft-owner"
  call: "0x0a252663dbcc0b073063d6420a40319e438cfa59"
  fn: "ownerOf(uint256)(address)"
  args: [4]
  is: "0x6fabdf4e61b6c613242390d0eb257cb47ab62b53"
  says: "another account owns NFT 4 at the block"
  for:
  - evidence-2
  - what
- id: "take-plain"
  call: "0xeda159a0339826c96c30d39a1be8588d82212395"
  data: "0xb4c2c7fa0000000000000000000000000000000000000000000000000000000000000004"
  from: "0x6fabdf4e61b6c613242390d0eb257cb47ab62b53"
  is: "0x"
  says: "its present owner can register it at the block"
  for:
  - what
  - evidence-2
  - justification
- id: "take-coded"
  call: "0xeda159a0339826c96c30d39a1be8588d82212395"
  data: "0xb4c2c7fa0000000000000000000000000000000000000000000000000000000000000004"
  from: "0x6fabdf4e61b6c613242390d0eb257cb47ab62b53"
  override: {"0xdc5998461a204a0bdca371e2051d6dc613a2b2f0": {"code": "0x60005460005560006000f3"}}
  reverts: true
  says: "the same call reverts once the earlier owner's account has code that needs more than 2,300 gas"
  for:
  - what
  - evidence-2
  - justification
- id: "last"
  tx: "0x3797f6f336b1b5ec74b27374eb17973d5b451a0fb3639efbb47790c6e2096364"
  to: "0xeda159a0339826c96c30d39a1be8588d82212395"
  ok: true
  says: "a real registration that replaced an earlier registrant succeeded"
  for:
  - evidence-1
- id: "holder-code"
  code: "0xdc5998461a204a0bdca371e2051d6dc613a2b2f0"
  is: "empty"
  says: "the earlier owner has no code at the block"
  for:
  - notes
- id: "balance"
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args: ["0xeda159a0339826c96c30d39a1be8588d82212395"]
  is: 2357522026046330572
  says: "the contract holds 2.36 ETH"
  for:
  - evidence-3
  - whose
  - notes
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

Registering an NFT here pays its previous registrant's rewards first, with a 2,300-gas transfer. If that account has taken code that needs more gas, the new owner's registration reverts and the NFT earns it nothing. No function skips the payment, so the registration stays with the old owner.

## Evidence

- [registerNFT](https://etherscan.io/address/0xeda159a0339826c96c30d39a1be8588d82212395#code) pays the previous registrant with transfer before it records the new one; [a real registration](https://etherscan.io/tx/0x3797f6f336b1b5ec74b27374eb17973d5b451a0fb3639efbb47790c6e2096364) did so.
- [NFT 4](https://etherscan.io/address/0xeda159a0339826c96c30d39a1be8588d82212395) is registered to an account that no longer owns it. Its owner can register it today, but not once that account has code that needs more than 2,300 gas.
- [The contract](https://etherscan.io/address/0xeda159a0339826c96c30d39a1be8588d82212395) holds 2.36 ETH of rewards for registered NFTs.

## Reviewer notes

### Mechanism

registerNFT (line 78 of NFTregistry.sol) checks that the caller owns the NFT, takes the previous registrant's points off, removes the NFT from its list and pays it what it has earned with previousOwnerpay.transfer (line 114). The transfer runs the account's code even when the amount is 0. Only then does it add the points to the new owner. withdrawRewards by the old registrant drops NFTs it no longer owns but leaves currentHolder, so the payment is still made afterwards. A caller who warms the old holder's account with an access list gets through when its receive then fits the stipend; code that refuses the transfer even warm stops everyone. No function changes the old holder or skips the payment.

At the block: 2.36 ETH, paid to registrants by points. NFT 4 was picked as an example; of the 230 NFTs I found registered, 43 stand with accounts that no longer own them.

### Checks

- eth_getCode at block 26,690,000: 6,952 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,690,000: no answer
- Sourcify for 0xeda159a0339826c96c30d39a1be8588d82212395: verified, name NFTRegistry
- value at block 26,690,000: 2.36 ETH + 1 priced token = $3,577
- Ruled out: PQ-40: the payment is not the old holder's only way to ETH the contract owes it; the one shut out is the next holder.
- Ruled out: a break at activation: the call succeeds while the old holder's account is plain.
- Ruled out: held ETH that locks: rewards already earned come out through withdrawRewards.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26690000.
- 2026-12-24: #4338: filed as a candidate, from the contracts that showed the pattern when it was proposed.
