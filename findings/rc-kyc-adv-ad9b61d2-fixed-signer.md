---
id: rc-kyc-adv-ad9b61d2-fixed-signer
format: 2
title: Tokedo token sale stops if both fixed KYC signers take real code
status: confirmed
severity: INFORMATIONAL
justification: Buyers submit KYC signatures; once both fixed signers' accounts have real code, purchases fail.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-20
block: 26670000
contract:
  address: "0xad9b61d2221422ec449f844a24430762be6ab23c"
  name: "RC_KYC_ADV"
  project: tokedo
  label:
  code: verified
  code_url: https://etherscan.io/address/0xad9b61d2221422ec449f844a24430762be6ab23c#code
  proxy_of:
  copies: 4
  family: "0xca4cf8324111da7e1676ad3df4acc4eb3d0ccefc3572a05a3df711211224669f"
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
unfixed: third-party
action: Deploy a replacement sale with replaceable KYC signers before both signer accounts take real code.
evidence_level: source
sources:
- who: "skylenet:T-01a28eae-aa2a-7700-b5ab-4cb597101628, DeepSeek"
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: buyTokens accepts a KYC signature only from one of two keys fixed in the constructor (isKycSigner), which buyers submit, so buyers cannot make migrated signers vouch (third-party); the sale stops once both migrate; INFORMATIONAL migration notice; every check re-ran ok on the node; no duplicate card for this address and pattern"
  claims: "d6002779f280a4069519751be4e070292eac50911aae0254c9b25ecd672349c1"
related: []
checks:
- id: signer1
  source: '0xad9b61d2221422ec449f844a24430762be6ab23c'
  file: RC_KYC_ADV.sol
  line: 100
  has: 'isKycSigner[0x9787295cdAb28b6640bc7e7db52b447B56b1b1f0] = true;'
  says: the constructor sets the first KYC signer
  for: [what, evidence-2, justification]
- id: signer2
  source: '0xad9b61d2221422ec449f844a24430762be6ab23c'
  file: RC_KYC_ADV.sol
  line: 101
  has: 'isKycSigner[0x3b3f379e49cD95937121567EE696dB6657861FB0] = true;'
  says: the constructor sets the second KYC signer
  for: [what, evidence-2, justification]
- id: buy
  source: '0xad9b61d2221422ec449f844a24430762be6ab23c'
  file: RC_KYC_ADV.sol
  line: 116
  has: 'function buyTokens(bytes32 buyerId, uint maxAmount, uint8 v, bytes32 r, bytes32 s) public payable returns (bool) {'
  says: a buyer submits the KYC signature with buyTokens
  for: [what, evidence-1]
- id: recover
  source: '0xad9b61d2221422ec449f844a24430762be6ab23c'
  file: RC_KYC_ADV.sol
  line: 123
  has: 'address signer = ecrecover(hash, _v, _r, _s);'
  says: the buyer's KYC signature is recovered with ecrecover
  for: [what, evidence-1, justification]
- id: require
  source: '0xad9b61d2221422ec449f844a24430762be6ab23c'
  file: RC_KYC_ADV.sol
  line: 125
  has: 'require( isKycSigner[signer], "isKycSigner[signer]");'
  says: the recovered signer must be one of the constructor's KYC signers
  for: [what, evidence-1, justification]
- id: sale
  source: '0xad9b61d2221422ec449f844a24430762be6ab23c'
  file: RC_KYC_ADV.sol
  line: 167
  has: 'tokenSaleContract = TokedoDaico(_tokenSaleContract);'
  says: the sale contract is TokedoDaico
  for: [project, what, evidence-3]
- id: team
  source: '0xad9b61d2221422ec449f844a24430762be6ab23c'
  file: RC_KYC_ADV.sol
  line: 296
  has: 'contract TokedoDaico is Ownable {'
  says: the verified source names TokedoDaico
  for: [project]
- id: start
  call: '0xad9b61d2221422ec449f844a24430762be6ab23c'
  fn: started()(bool)
  is: true
  says: the sale has started at the block
  for: [what, evidence-3]
- id: end
  call: '0xad9b61d2221422ec449f844a24430762be6ab23c'
  fn: ended()(bool)
  is: false
  says: the sale has not ended at the block
  for: [what, evidence-3]
- id: remaining
  call: '0xad9b61d2221422ec449f844a24430762be6ab23c'
  fn: remainingTokens()(uint256)
  is: '20000000000000000000000000'
  says: the sale offers 20,000,000 tokens at the block
  for: [what, evidence-3]
- id: sold
  call: '0xad9b61d2221422ec449f844a24430762be6ab23c'
  fn: soldTokens()(uint256)
  is: '0'
  says: no token has been sold through this contract at the block
  for: [what]
- id: endtime
  call: '0xad9b61d2221422ec449f844a24430762be6ab23c'
  fn: endTime()(uint256)
  is: '15375347350'
  says: the end time is far in the future, so the sale stays open
  for: [what]
- id: kyc1
  call: '0xad9b61d2221422ec449f844a24430762be6ab23c'
  fn: isKycSigner(address)(bool)
  args:
  - '0x9787295cdAb28b6640bc7e7db52b447B56b1b1f0'
  is: true
  says: the first constructor signer is an active KYC signer
  for: [what, evidence-2]
- id: kyc2
  call: '0xad9b61d2221422ec449f844a24430762be6ab23c'
  fn: isKycSigner(address)(bool)
  args:
  - '0x3b3f379e49cD95937121567EE696dB6657861FB0'
  is: true
  says: the second constructor signer is an active KYC signer
  for: [what, evidence-2]
- id: no-setter
  selector: '0xad9b61d2221422ec449f844a24430762be6ab23c'
  fn: setKycSigner(address)
  absent: true
  says: no setKycSigner selector is in the runtime code
  for: [justification, action]
- id: sale-slot
  storage: '0xad9b61d2221422ec449f844a24430762be6ab23c'
  slot: '0x2'
  is: '0x0000000000000000000000008b850e007736b24f7a81ad776d3e7e0a5c6df4d7'
  says: slot 2 holds the TokedoDaico sale contract
  for: [what, evidence-3]
- id: sale-owner
  call: '0x8b850e007736b24f7a81ad776d3e7e0a5c6df4d7'
  fn: owner()(address)
  is: '0x644A7ba576a1132765625133D311419b72570053'
  says: the sale contract owner
  for: [what, evidence-3]
- id: sale-token
  call: '0x8b850e007736b24f7a81ad776d3e7e0a5c6df4d7'
  fn: tokenContract()(address)
  is: '0xF89bAa73f7319bcb8a645F4c7A8e7cDB296acddB'
  says: the token sold is Tokedo (TKD)
  for: [what, evidence-3]
- id: sale-rc
  call: '0x8b850e007736b24f7a81ad776d3e7e0a5c6df4d7'
  fn: rc(address)(bool)
  args:
  - '0xad9b61d2221422ec449f844a24430762be6ab23c'
  is: true
  says: the sale contract authorizes this RC contract to send tokens
  for: [what, evidence-3]
- id: token-balance
  call: '0xf89baa73f7319bcb8a645f4c7a8e7cdb296acddb'
  fn: balanceOf(address)(uint256)
  args:
  - '0x8b850e007736b24f7a81ad776d3e7e0a5c6df4d7'
  is: '38285697584859586839022365'
  says: the sale contract holds 38,285,697.584859586839022365 TKD for sale
  for: [what, evidence-3]
- id: token-symbol
  call: '0xf89baa73f7319bcb8a645f4c7a8e7cdb296acddb'
  fn: symbol()(string)
  is: TKD
  says: the token symbol is TKD
  for: [what, evidence-3]
- id: code
  code: '0xad9b61d2221422ec449f844a24430762be6ab23c'
  is: contract
  bytes: 5132
  says: the address runs 5,132 bytes of code at the block
  for: [notes]
- id: no-upgrade
  storage: '0xad9b61d2221422ec449f844a24430762be6ab23c'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0'
  says: no EIP-1967 implementation is set
  for: [upgradeable, notes]
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xad9b61d2221422ec449f844a24430762be6ab23c'
  is: '0'
  says: the card address holds no ETH at the block
  for: [notes, whose]
---

## What happens

RC_KYC_ADV sells Tokedo tokens to buyers who submit a KYC signature. It accepts a signature from either of two keys fixed in the constructor; no function replaces them. Either key's signature passes, so once both keys' accounts have real code, purchases fail; buyers cannot make them vouch.

## Evidence

- [Verified source](https://etherscan.io/address/0xad9b61d2221422ec449f844a24430762be6ab23c#code): buyTokens takes a KYC signature, recovers the signer with ecrecover, and requires isKycSigner[signer].
- [Constructor](https://etherscan.io/address/0xad9b61d2221422ec449f844a24430762be6ab23c#code): the two KYC signer addresses are set in the constructor, with no function writing isKycSigner.
- [Sale contract](https://etherscan.io/address/0x8b850e007736b24f7a81ad776d3e7e0a5c6df4d7#code): it holds 38,285,697.58 TKD for the open sale and authorizes this RC contract.

## Reviewer notes

### Mechanism

buyTokens(buyerId, maxAmount, v, r, s) calls buyImplementation, which builds keccak256(abi.encodePacked("Atomax authorization:", address(this), buyer, buyerId, maxAmount)), recovers signer with ecrecover, and requires isKycSigner[signer] (RC_KYC_ADV.sol lines 116-125). The AtomaxKyc constructor sets isKycSigner for 0x9787295cdAb28b6640bc7e7db52b447B56b1b1f0 and 0x3b3f379e49cD95937121567EE696dB6657861FB0 (lines 99-102); no function writes the mapping after construction. buyImplementation then calls takeEther and giveToken, which uses tokenSaleContract.sendTokens to transfer Tokedo tokens (lines 194-197, 268-278). Slot 2 holds the sale contract 0x8b850e007736b24f7a81ad776d3e7e0a5c6df4d7, whose owner is 0x644A7ba576a1132765625133D311419b72570053; the sale contract authorizes this RC contract and holds 38,285,697.584859586839022365 TKD. endTime is 15375347350 and ended() is false, so the sale stays open; soldTokens is 0 and remainingTokens is 20,000,000 tokens. A signer whose account has real code recovers to no address and isKycSigner is false for it; the other key still signs, so purchases fail only once both have migrated; the buyer cannot make the signer vouch. No function changes the two keys, so only a new sale deployment replaces them.

### Checks

- Verified source RC_KYC_ADV.sol: lines 99-102 set both signer keys in the constructor; lines 116-125 recover and check the signer; line 167 stores TokedoDaico; line 296 names TokedoDaico.
- Calls at block 26,670,000: started() true, ended() false, endTime() 15375347350, remainingTokens() 20000000000000000000000000, soldTokens() 0, tokenPrice() 1400000000000000, etherMinimum() 1000000000000000000; isKycSigner true for both constructor keys.
- Storage slot 2 is 0x8b850e007736b24f7a81ad776d3e7e0a5c6df4d7; its owner() is 0x644A7ba576a1132765625133D311419b72570053, tokenContract() is 0xF89bAa73f7319bcb8a645F4c7A8e7cDB296acddB (Tokedo, TKD), rc(0xad9b61d2221422ec449f844a24430762be6ab23c) is true, and balanceOf(sale) is 38285697584859586839022365.
- Code at block: 5,132 bytes; EIP-1967 implementation slot is 0. Four addresses run the same code: 0xad9b61d2221422ec449f844a24430762be6ab23c, 0x65cfac6e114860410147cb164a69b54e17180112, 0x8e3a001045ee84ad376e18506341118df8210153 and 0xae4968bd614921eacc74bb859b4421b3ee0aaa0c; this card covers the first with copies 4.
- Value: 0 ETH and no priced tokens at the card address; the 38.3M TKD is held by the sale contract, not this address.

### History

- 2026-12-20: scaffolded by tools/new_finding.py at block 26670000.
- 2026-12-20: #4017 (second reader): confirmed; isKycSigner accepts either key, so the sale stops only when both migrate.
