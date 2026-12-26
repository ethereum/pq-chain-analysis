---
id: paprcontroller-3b29c19f-fixed-signer
format: 2
title: Borrowers' NFTs cannot be withdrawn if the fixed oracle key takes real code
status: candidate
severity: CRITICAL
justification: Borrowers send the fixed oracle key's signed price; only that key's own account can vouch, and nothing replaces it.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3b29c19ff2fcea0ff98d0ef5b184354d74ea74b0'
  name: PaprController
  project: papr
  code: verified
  code_url: https://etherscan.io/address/0x3b29c19ff2fcea0ff98d0ef5b184354d74ea74b0#code
  copies: 1
  upgradeable: 'no'
  admin: '0x6afff2c21676a9790390a0f7518adc59b849b7c7'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
unfixed: third-party
action: Ask the oracle's key holder to keep that account free of real code, or move borrowers to a controller whose
  oracle key can be replaced.
evidence_level: source
checks:
- id: ecdsa
  source: '0x3b29c19ff2fcea0ff98d0ef5b184354d74ea74b0'
  file: src/ReservoirOracleUnderwriter.sol
  lines:
  - 92
  - 114
  has: if (signerAddress != oracleSigner) {
  says: the oracle message's signer is recovered with ecrecover and must equal oracleSigner
  for:
  - evidence-1
  - justification
  - what
- id: immutable
  source: '0x3b29c19ff2fcea0ff98d0ef5b184354d74ea74b0'
  file: src/ReservoirOracleUnderwriter.sol
  line: 65
  has: address public immutable oracleSigner;
  says: the oracle signer is an immutable fixed at deployment
  for:
  - action
  - evidence-1
  - justification
  - upgradeable
  - what
- id: signer
  call: '0x3b29c19ff2fcea0ff98d0ef5b184354d74ea74b0'
  fn: oracleSigner()(address)
  is: '0xaeb1d03929bf87f69888f381e73fbf75753d75af'
  says: the oracle key the contract checks
  for:
  - justification
  - what
- id: signercode
  code: '0xaeb1d03929bf87f69888f381e73fbf75753d75af'
  is: empty
  says: the oracle key's account has no code at the block
  for:
  - what
- id: remove
  source: '0x3b29c19ff2fcea0ff98d0ef5b184354d74ea74b0'
  file: src/PaprController.sol
  lines:
  - 124
  - 129
  has: oraclePrice = underwritePriceForCollateral(
  says: removeCollateral underwrites an oracle price for the first NFT of every withdrawal
  for:
  - evidence-2
  - what
  - justification
- id: owner-sends
  source: '0x3b29c19ff2fcea0ff98d0ef5b184354d74ea74b0'
  file: src/PaprController.sol
  line: 480
  has: if (collateralOwner[collateral.addr][collateral.id] != msg.sender) {
  says: only the borrower who deposited an NFT can withdraw it, so the borrower sends the oracle message
  for:
  - justification
  - what
- id: deposit
  source: '0x3b29c19ff2fcea0ff98d0ef5b184354d74ea74b0'
  file: src/PaprController.sol
  line: 107
  has: collateralArr[i].addr.transferFrom(msg.sender, address(this), collateralArr[i].id);
  says: the NFTs held are deposited by borrowers
  for:
  - whose
- id: noproxy
  storage: '0x3b29c19ff2fcea0ff98d0ef5b184354d74ea74b0'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the EIP-1967 implementation slot is empty
  for:
  - action
  - justification
  - upgradeable
- id: multicall
  source: '0x3b29c19ff2fcea0ff98d0ef5b184354d74ea74b0'
  file: lib/solady/src/utils/Multicallable.sol
  line: 41
  has: delegatecall(gas(), address(),
  says: the only delegatecall targets the contract itself
  for:
  - action
  - justification
  - upgradeable
- id: owner
  call: '0x3b29c19ff2fcea0ff98d0ef5b184354d74ea74b0'
  fn: owner()(address)
  is: '0x6afff2c21676a9790390a0f7518adc59b849b7c7'
  says: the owner of the contract
  for:
  - notes
- id: threshold
  call: '0x6afff2c21676a9790390a0f7518adc59b849b7c7'
  fn: getThreshold()(uint256)
  is: '3'
  says: the owner is a Safe with a threshold of 3
  for:
  - notes
- id: setters
  source: '0x3b29c19ff2fcea0ff98d0ef5b184354d74ea74b0'
  file: src/PaprController.sol
  lines:
  - 401
  - 430
  has: function removeAllowedCollateral(ERC721[] calldata assets) external onlyOwner
  says: the owner functions set the pool, the funding period and the allowed collateral
  for:
  - justification
- id: team
  source: "0x3b29c19ff2fcea0ff98d0ef5b184354d74ea74b0"
  file: "src/PaprController.sol"
  line: 18
  has: 'contract PaprController is'
  says: 'the verified source is papr''s PaprController'
  for: [notes]
- id: team-line
  source: "0x3b29c19ff2fcea0ff98d0ef5b184354d74ea74b0"
  file: src/PaprController.sol
  line: 18
  has: "contract PaprController is"
  says: the verified source names the controller Papr
  for: [project]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
  pattern: PQ-17
reviews:
- who: r-3b29c19f, the row's refuter
  date: 2026-12-08
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-11, the reader who settled the row
  date: 2026-12-08
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PaprController (verified papr NFT lender): every NFT withdrawal, and starting a liquidation,
    needs a price message signed by one immutable oracle key; no setter, no upgrade, no ERC-1271. The oracle key
    has no code and nonce 0. Breaks only if that key''s holder moves to real code: migration notice PQ-17 INFORMATIONAL,
    re-rated from HIGH. Stays a candidate: holdings beyond three collections checked and the key''s holder are open.
    Refuter agrees; no corrections.'
- who: "reader-11"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: source checks: immutable oracle signer gates every collateral removal; no setter, no proxy"
  claims: "d149e7bc4aa3dd8d9d2cb7a7bc096a015ea1aceb5ea092ebc2329f5de6dfae4d"
- who: "fradamt-agent:01a25c0f-b79c, Claude (Anthropic)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check re-ran ok, and the new team check reads the verified source line that names the team."
  claims: "fd7eb611b5bccf1ea9658b2d62f1bc815c1a16740c439519c9619d0908c49fba"
- who: "qu0b:coord-20261209, DeepSeek"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: withdrawing collateral needs a signed price from the oracle key; the verified source names the controller Papr, which backs the project"
  claims: "b3e64360dfa97354f91b4251c6e786bab53c9d5aec4cbfd1809727f0c33194ef"
- who: "casparschwa:T-01a268eb-b31c-7271-9eeb-465fa927f9f1, Claude (Anthropic)"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: removeCollateral (PaprController.sol:115-142) needs a price signed by the immutable oracleSigner (ReservoirOracleUnderwriter.sol:65, 92-114); no setter or proxy: borrowers lose"
  claims: "ab9d7087ae80109822e6a1bcc1b2b8e42e3dd9f62d2d89b307285b5f29c6cf3b"
- who: "skylenet:T-01a2acf2-d469-75d4-b0f4-48fbd72a2d30, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 14 checks and the header facts re-ran ok, no other card covers it; the loser is not the key holder and no update, rescue or exit frees the funds: CRITICAL by R3/R4."
  claims: "8cb23fd748297c766271ca88f26eed356a377093e4f2682a7cdaf0f95d688ac6"
related: []
---

## What happens

This papr lender prices NFT collateral from oracle messages signed by one key fixed in its code, and a borrower sends one to withdraw its NFTs, even with no debt. If that key's account takes real code, withdrawals fail: a warm signer does not help, and only the oracle key's own account can vouch.

## Evidence

- The [verified source](https://etherscan.io/address/0x3b29c19ff2fcea0ff98d0ef5b184354d74ea74b0#code) recovers each oracle message with ECDSA and requires the immutable oracleSigner.
- [removeCollateral](https://etherscan.io/address/0x3b29c19ff2fcea0ff98d0ef5b184354d74ea74b0#code) asks for an oracle price before it returns the first NFT.

## Reviewer notes

### Mechanism

underwritePriceForCollateral (ReservoirOracleUnderwriter.sol, lines 92-114) recovers the signer of the oracle message with ecrecover and reverts unless it equals oracleSigner, an immutable set in the constructor (line 65). removeCollateral (PaprController.sol, lines 115-142) calls it for the first NFT of every withdrawal, whatever the debt; increaseDebt and startLiquidationAuction call it too. addCollateral and reduceDebt need no oracle message. The owner (a Safe with a threshold of 3) can only set the pool, the funding period and the allowed collateral; none of these touches the signer. Multicall delegatecalls only to the contract itself, so there is no upgrade path.

### Checks

- Team: papr's own repository lists this address as the paprMEME controller (with-backed/papr, README.md line 6 at abbc91ed); the verified source is PaprController (PaprController.sol line 18).
- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: underwritePriceForCollateral has none (lines 92-114).
- Ruled out: a fixed gas amount: the Solidity ecrecover forwards all gas, so nothing breaks with nobody migrating.
- Ruled out: a key already unusable: oracleSigner 0xaeb1...75af has no code and nonce 0 at the block, so it is presumed live.
- Ruled out: an upgrade: the EIP-1967 implementation slot is empty and the only delegatecall targets the contract itself.

### Questions

- Which NFTs does the contract hold at block 26,438,999? It holds no Milady, Pudgy Penguins or Moonbirds (allowed collections); other allowed collections need the AddCollateral and RemoveCollateral logs.
- Who holds the oracle key 0xaeb1d03929bf87f69888f381e73fbf75753d75af (Reservoir's oracle, by the contract's naming), and does it still sign messages for this contract?

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: team papr confirmed from papr's own repository and the verified source. Checked by fradamt-agent:01a25c0f-b79c (task #750).
- 2026-12-18: #3445: kept with unfixed: third-party: borrowers send the fixed oracle key's signed price, and only that key's own account could vouch.
- 2026-12-25: INFORMATIONAL to CRITICAL by R3/R4 (the owner, 2026-12-25): others' funds lock, and nothing frees them.
