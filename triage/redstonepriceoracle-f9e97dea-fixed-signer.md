---
id: redstonepriceoracle-f9e97dea-fixed-signer
format: 2
title: Price oracle loses RedStone signers whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: 'If the key takes real code, readers of the oracle lose the fresh price and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf9e97dea52d98c80042644497e6370f9b444cc60'
  name: RedStonePriceOracle
  code: verified
  code_url: https://etherscan.io/address/0xf9e97dea52d98c80042644497e6370f9b444cc60#code
  copies: 1
  upgradeable: 'no'
  admin: '0x83fc28e6962e41e38f7854308eff827e3f6b906b'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: Deploy a new oracle with RedStone's current signers before three of these five signer keys move to real
  code.
evidence_level: source
checks:
- id: ecrecover
  source: '0xf9e97dea52d98c80042644497e6370f9b444cc60'
  file: node_modules/@redstone-finance/evm-connector/contracts/libs/SignatureLib.sol
  line: 25
  has: return ecrecover(signedHash, v, r, s);
  says: the signer of each data package is recovered with the ecrecover precompile
  for:
  - what
- id: recover
  source: '0xf9e97dea52d98c80042644497e6370f9b444cc60'
  file: node_modules/@redstone-finance/evm-connector/contracts/core/RedstoneConsumerBase.sol
  lines:
  - 220
  - 224
  has: signerIndex = getAuthorisedSignerIndex(signerAddress);
  says: the recovered address is mapped to a signer index by getAuthorisedSignerIndex
  for:
  - what
- id: signers
  source: '0xf9e97dea52d98c80042644497e6370f9b444cc60'
  file: node_modules/@redstone-finance/evm-connector/contracts/data-services/PrimaryProdDataServiceConsumerBase.sol
  lines:
  - 19
  - 27
  has: if (signerAddress == 0x8BB8F32Df04c8b654987DAaeD53D6B6091e3B774) {
  says: the authorised signers are constant addresses in the code
  for:
  - action
  - evidence-1
  - justification
  - what
- id: unauth
  source: '0xf9e97dea52d98c80042644497e6370f9b444cc60'
  file: node_modules/@redstone-finance/evm-connector/contracts/data-services/PrimaryProdDataServiceConsumerBase.sol
  line: 30
  has: revert SignerNotAuthorised(signerAddress);
  says: any other recovered address makes the call revert
  for:
  - evidence-1
  - justification
  - what
- id: threshold
  call: '0xf9e97dea52d98c80042644497e6370f9b444cc60'
  fn: getUniqueSignersThreshold()(uint8)
  is: '3'
  says: three unique authorised signers are needed per feed
  for:
  - action
  - evidence-1
  - justification
  - what
- id: service
  call: '0xf9e97dea52d98c80042644497e6370f9b444cc60'
  fn: getDataServiceId()(string)
  is: redstone-primary-prod
  says: the signers are those of RedStone's primary production data service
  for:
  - action
  - what
- id: usdt
  call: '0xf9e97dea52d98c80042644497e6370f9b444cc60'
  fn: prices(bytes32)(uint256,uint256)
  args:
  - '0x5553445400000000000000000000000000000000000000000000000000000000'
  is:
  - '100000000'
  - '1752491243'
  says: the USDT price was last stored at timestamp 1752491243, 2025-07-14
  for:
  - what
- id: "who-sends"
  source: "0xf9e97dea52d98c80042644497e6370f9b444cc60"
  file: "contracts/Aqua/RedStonePriceOracle.sol"
  line: 37
  has: "function updatePrices("
  says: "updatePrices doesn't limit who sends it: any account can bring the signature"
  for:
  - what
  - justification
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
  pattern: PQ-17
reviews:
- who: r-f9e97dea, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-25, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Migration notice: price updates need 3 of 5 RedStone keys fixed in the code; candidate until
    it is known which market reads this oracle.'
- who: "reader-25"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: five RedStone signer constants with threshold 3; an unknown signer reverts updatePrices; no setter or upgrade; USDT price last stored 2025-07-14"
  claims: "d254ba5305a99ac0dbfb58e7784b5c922b3820690dcde16d2ba1e34c4f75a7b8"
related: []
---

## What happens

This oracle stores a price only when 3 of 5 RedStone signer keys, fixed in its code, sign it with ECDSA. A key whose account takes real code no longer recovers, so its reports make an update fail. Readers of the oracle cannot make it vouch. Its USDT price was last stored on 2025-07-14.

## Evidence

- [getAuthorisedSignerIndex](https://sourcify.dev/#/lookup/0xf9e97dea52d98c80042644497e6370f9b444cc60) accepts five constant signer addresses, needs three of them, and reverts for any other address.

## Reviewer notes

### Mechanism

updatePrices (RedStonePriceOracle, lines 37-60) is open to anyone; it calls extractPrice on the contract itself with the RedStone payload appended (line 50). For each data package, RedstoneConsumerBase recovers the signer with ecrecover (SignatureLib line 25, RedstoneConsumerBase lines 220-224) and maps it through getAuthorisedSignerIndex, an if/else chain of five constant addresses that reverts with SignerNotAuthorised for any other (PrimaryProdDataServiceConsumerBase lines 19-30). Each feed needs 3 unique signers (line 13, RedstoneConsumerBase lines 299-303). Under EIP-8151 a signer whose account has real code recovers to nothing, so a payload with its package reverts; with two such keys a payload can still omit them, with three the quorum cannot be met. The owner (a Safe) can only set price ids and the expiry time; the contract is not a proxy, so the signer list changes only with a new deployment. Amended text: readers of the oracle need the key's signature and lose the fresh price when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for signers: the recovery is a bare ecrecover (SignatureLib line 25) followed by the constant comparison, with no other branch.
- Ruled out: a signer setter: RedStonePriceOracle has only setPriceId and setPriceExpiryTime as owner functions (lines 62, 72), and the tool reads no proxy slots or upgrade selector.
- Ruled out: a fixed gas amount: ecrecover is called from Solidity, which forwards all gas.
- Ruled out: signers already with code: all five signer addresses have no code and nonce 0 at the block.
- Ruled out: a closed path: updatePrices has no access control and no pause, so the path stays open even though the stored prices read are old.

### Questions

- Which Comptroller, if any, uses this address as its price oracle at block 26,438,999, and what do its markets hold? That needs the Comptroller's NewPriceOracle logs.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ as a candidate, unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#6011).
