---
id: redstonepriceoracle-f9e97dea-fixed-signer
format: 2
title: "Aqua suppliers can't withdraw once three price oracle signers take real code"
status: confirmed
severity: HIGH
justification: "Suppliers' deposits would stay locked: a withdrawal needs a price under a minute old, and only the owner can lift that."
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
impact: funds-locked
unfixed: third-party
action: "Point Aqua to an oracle with replaceable signers before three of these five keys move to real code."
evidence_level: source
checks:
- id: supplier-code
  code: '0x1e95a46320ee2ba45777f1ed9f72179199979a0f'
  is: delegation
  target: '0x63c0c19a282a1b52b07dd5a65b58948a07dae32b'
  at: 26438999
  says: "the supplier in the withdrawal checks is a key with an EIP-7702 delegation"
  for: [notes]
- id: actor-threshold
  call: '0x83fc28e6962e41e38f7854308eff827e3f6b906b'
  fn: getThreshold()(uint256)
  is: '3'
  at: 26438999
  says: "the account that can make this change is a Safe that acts on 3 of its owners' approvals"
  for: [justification, action, notes]
- id: actor-owners
  call: '0x83fc28e6962e41e38f7854308eff827e3f6b906b'
  fn: getOwners()(address[])
  is: ["0x3f1dc467a002504030c0402e1b544a447be9d1e1", "0x6044eef7179034319e2c8636ea885b37cbfa9aba", "0xb3e1859e64a0001f7812017652f7ca0087398621", "0x861c373ea4e04b1736e2aeadf68cd42fc0af28ee", "0x011c99220db1b61d535e4615710cacf158f9911f"]
  at: 26438999
  says: "the Safe has 5 owners"
  for: [justification, action, notes]
- id: comptroller
  call: "0x3ba16ac2a67d126bf1dba0a81e6c75073efd95d9"
  fn: "oracle()(address)"
  is: "0xf9e97dea52d98c80042644497e6370f9b444cc60"
  says: "Aqua's vault, the comptroller of its lending markets, takes its prices from this oracle"
  for: [what, evidence-2, action, justification]
- id: cash
  call: "0xc41d25382889b1e484e28c4f9bbdbd6b6117e6b2"
  fn: "getCash()(uint256)"
  is: 771991310211191498
  says: "Aqua's WETH market holds 0.772 WETH of its suppliers"
  for: [what, justification, notes]
- id: locked
  call: "0xc41d25382889b1e484e28c4f9bbdbd6b6117e6b2"
  fn: "redeem(uint256)"
  args: ["9986488624543885"]
  from: "0x1e95a46320ee2ba45777f1ed9f72179199979a0f"
  reverts_with: "81927929"
  says: "a supplier with no debt can't withdraw its own deposit without a fresh price (StalePrice)"
  for: [what, evidence-3, justification]
- id: no-debt
  call: "0xc41d25382889b1e484e28c4f9bbdbd6b6117e6b2"
  fn: "borrowBalanceStored(address)(uint256)"
  args: ["0x1e95a46320ee2ba45777f1ed9f72179199979a0f"]
  is: 0
  says: "that supplier owes the market nothing"
  for: [evidence-3, notes]
- id: no-exit
  call: "0x3ba16ac2a67d126bf1dba0a81e6c75073efd95d9"
  fn: "exitMarket(address)"
  args: ["0xc41d25382889b1e484e28c4f9bbdbd6b6117e6b2"]
  from: "0x1e95a46320ee2ba45777f1ed9f72179199979a0f"
  reverts_with: "81927929"
  says: "leaving the market as collateral needs a fresh price too"
  for: [notes, justification]
- id: expiry-frees
  call: "0xc41d25382889b1e484e28c4f9bbdbd6b6117e6b2"
  data: "0xdb006a7500000000000000000000000000000000000000000000000000237aa89304f88d"
  from: "0x1e95a46320ee2ba45777f1ed9f72179199979a0f"
  override:
    "0xf9e97dea52d98c80042644497e6370f9b444cc60":
      stateDiff:
        "0x0000000000000000000000000000000000000000000000000000000000000002": "0x000000000000000000000000000000000000000000000000000000e8d4a51000"
  is: "0x0000000000000000000000000000000000000000000000000000000000000000"
  says: "with the expiry time raised, the same withdrawal passes on the old price"
  for: [notes, justification]
- id: expiry-now
  call: "0xf9e97dea52d98c80042644497e6370f9b444cc60"
  fn: "priceExpiryTime()(uint256)"
  is: 60
  says: "a price counts for 60 seconds"
  for: [what, justification]
- id: stale-line
  source: "0xf9e97dea52d98c80042644497e6370f9b444cc60"
  file: "RedStonePriceOracle.sol"
  lines: [76, 81]
  has: "revert StalePrice(address(cToken));"
  says: "getUnderlyingPrice reverts once the stored price is older than the expiry time"
  for: [what, justification, notes]
- id: owner-sets
  call: "0xf9e97dea52d98c80042644497e6370f9b444cc60"
  data: "0x61436e07000000000000000000000000000000000000000000000000000000e8d4a51000"
  from: "0x83fc28e6962e41e38f7854308eff827e3f6b906b"
  is: "0x"
  says: "the owner, a Safe, can raise the expiry time"
  for: [justification, notes]
- id: admin-sets
  call: "0x3ba16ac2a67d126bf1dba0a81e6c75073efd95d9"
  fn: "_setPriceOracle(address)(uint256)"
  args: ["0x5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a11"]
  from: "0x83fc28e6962e41e38f7854308eff827e3f6b906b"
  is: 0
  says: "the same Safe can give Aqua's vault another oracle (0 means done)"
  for: [action, notes]
- id: safe-live
  call: "0x83fc28e6962e41e38f7854308eff827e3f6b906b"
  fn: "nonce()(uint256)"
  is: 214
  says: "the Safe has executed 214 transactions"
  for: [notes]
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
- who: "skylenet:T-01a2bffe-51b3-7155-9cbc-e7830a824901, DeepSeek"
  date: 2026-12-29
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Node and source checks confirm five constant signers with threshold three, a 60-second price expiry blocking a debt-free withdrawal, and a 3-of-5 Safe that can raise the expiry or switch oracles."
  claims: "4e783b831addb82a986bff6668685c51d2ee2f83b928d03156d3dd82bc8f19e3"
related: []
---

## What happens

Aqua's lending markets take prices from this oracle. A price counts for 60 seconds, and storing a new one needs three of five RedStone keys fixed in the code. Once three of them take real code, no price can be stored, and suppliers whose deposit is collateral can't withdraw it, even with no debt.

## Evidence

- [getAuthorisedSignerIndex](https://sourcify.dev/#/lookup/0xf9e97dea52d98c80042644497e6370f9b444cc60) accepts five constant signer addresses, needs three of them, and reverts for any other address.
- [Aqua's vault](https://etherscan.io/address/0x3ba16ac2a67d126bf1dba0a81e6c75073efd95d9) names this contract as its price oracle.
- A supplier with no debt can't withdraw from the [WETH market](https://etherscan.io/address/0xc41d25382889b1e484e28c4f9bbdbd6b6117e6b2) without a fresh price: the call reverts at the block.

## Reviewer notes

### Mechanism

updatePrices (RedStonePriceOracle, lines 37-60) is open to anyone; it calls extractPrice on the contract itself with the RedStone payload appended (line 50). For each data package, RedstoneConsumerBase recovers the signer with ecrecover (SignatureLib line 25, RedstoneConsumerBase lines 220-224) and maps it through getAuthorisedSignerIndex, an if/else chain of five constant addresses that reverts with SignerNotAuthorised for any other (PrimaryProdDataServiceConsumerBase lines 19-30). Each feed needs 3 unique signers (line 13, RedstoneConsumerBase lines 299-303). Under EIP-8151 a signer whose account has real code recovers to nothing, so a payload with its package reverts; with two such keys a payload can still omit them, with three the quorum cannot be met. The owner (a Safe) can only set price ids and the expiry time; the contract is not a proxy, so the signer list changes only with a new deployment. Amended text: suppliers send the withdrawal and need the keys' signatures; the keys' holders don't lose by it, and no call replaces a key: unfixed third-party (patterns.md PQ-17).

Money behind the signatures: Aqua's comptroller 0x3ba1…95d9 checks a supplier's liquidity with getUnderlyingPrice when the market is its collateral, and exitMarket makes the same check. So without fresh signatures that deposit stays in. A supplier outside the collateral set withdraws freely. Two settings free the others, both by the Safe 0x83fc…906b (3 signatures): a longer priceExpiryTime here, or another oracle in the comptroller. A live admin's setting: HIGH.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for signers: the recovery is a bare ecrecover (SignatureLib line 25) followed by the constant comparison, with no other branch.
- Ruled out: a signer setter: RedStonePriceOracle has only setPriceId and setPriceExpiryTime as owner functions (lines 62, 72), and the tool reads no proxy slots or upgrade selector.
- Ruled out: a fixed gas amount: ecrecover is called from Solidity, which forwards all gas.
- Ruled out: signers with code: all five have none, and nonce 0.
- Ruled out: a closed path: updatePrices has no access control and no pause, so the path is open though the stored prices are old.
- The comptroller was found from its NewPriceOracle event at block 19,980,847. Other users of the oracle: none found in its internal calls since block 19,400,000.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ as a candidate, unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#6011).
- 2026-12-28: INFORMATIONAL to HIGH: its comptroller was found, and suppliers' deposits sit behind the signatures (#6011).
- 2026-12-29: a check named 0x1e95a463, a supplier, as the one who can make the fix; that is the Safe (batch 23, #6034).
