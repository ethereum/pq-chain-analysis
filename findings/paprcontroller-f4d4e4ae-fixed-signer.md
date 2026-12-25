---
id: paprcontroller-f4d4e4ae-fixed-signer
format: 2
title: Borrowers' NFTs lock here if the fixed oracle key's account takes real code
status: candidate
severity: CRITICAL
justification: Borrowers submit the oracle's signed price; the key is fixed in code, and only the oracle's account
  could vouch.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf4d4e4ae7fd9cbafc24b9b0da2596260c8368314'
  name: PaprController
  code: verified
  code_url: https://etherscan.io/address/0xf4d4e4ae7fd9cbafc24b9b0da2596260c8368314#code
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
action: Keep the oracle key's account free of real code, or have borrowers withdraw their NFTs before it moves;
  borrowers cannot make it vouch.
evidence_level: source
checks:
- id: ecdsa
  source: '0xf4d4e4ae7fd9cbafc24b9b0da2596260c8368314'
  file: src/ReservoirOracleUnderwriter.sol
  line: 92
  has: address signerAddress = ecrecover(
  says: the oracle message's signature is recovered with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0xf4d4e4ae7fd9cbafc24b9b0da2596260c8368314'
  file: src/ReservoirOracleUnderwriter.sol
  lines:
  - 112
  - 113
  has: if (signerAddress != oracleSigner) {
  says: a price whose recovered signer is not oracleSigner reverts
  for:
  - evidence-1
  - justification
  - what
- id: immutable
  source: '0xf4d4e4ae7fd9cbafc24b9b0da2596260c8368314'
  file: src/ReservoirOracleUnderwriter.sol
  line: 65
  has: address public immutable oracleSigner;
  says: the oracle signer is an immutable set at deployment
  for:
  - action
  - evidence-1
  - justification
  - what
- id: inbytecode
  bytecode: '0xf4d4e4ae7fd9cbafc24b9b0da2596260c8368314'
  has: aeb1d03929bf87f69888f381e73fbf75753d75af
  says: the signer address is embedded in the runtime code
  for:
  - action
  - justification
  - upgradeable
- id: remove
  source: '0xf4d4e4ae7fd9cbafc24b9b0da2596260c8368314'
  file: src/PaprController.sol
  lines:
  - 115
  - 120
  has: oraclePrice = underwritePriceForCollateral(
  says: removeCollateral asks for a signed price for the first NFT before any is returned
  for:
  - action
  - evidence-2
  - what
- id: borrow
  source: '0xf4d4e4ae7fd9cbafc24b9b0da2596260c8368314'
  file: src/PaprController.sol
  lines:
  - 478
  - 479
  has: underwritePriceForCollateral(asset, ReservoirOracleUnderwriter.PriceKind.LOWER, oracleInfo, true);
  says: borrowing asks for a signed price
  for:
  - what
- id: liquidate
  source: '0xf4d4e4ae7fd9cbafc24b9b0da2596260c8368314'
  file: src/PaprController.sol
  lines:
  - 330
  - 331
  has: underwritePriceForCollateral(collateral.addr, ReservoirOracleUnderwriter.PriceKind.TWAP, oracleInfo, false);
  says: starting a liquidation asks for a signed price
  for:
  - what
- id: deposit
  source: '0xf4d4e4ae7fd9cbafc24b9b0da2596260c8368314'
  file: src/PaprController.sol
  line: 98
  has: collateralArr[i].addr.transferFrom(msg.sender, address(this), collateralArr[i].id);
  says: users' NFTs are moved into the contract as collateral
  for:
  - what
  - whose
- id: signer
  call: '0xf4d4e4ae7fd9cbafc24b9b0da2596260c8368314'
  fn: oracleSigner()(address)
  is: '0xaeb1d03929bf87f69888f381e73fbf75753d75af'
  says: the oracle signer at the block
  for:
  - evidence-3
  - what
- id: signercode
  code: '0xaeb1d03929bf87f69888f381e73fbf75753d75af'
  is: empty
  says: the oracle signer's account has no code today
  for:
  - evidence-3
  - what
- id: signernonce
  nonce: '0xaeb1d03929bf87f69888f381e73fbf75753d75af'
  is: 0
  says: the oracle signer has never sent a transaction
  for:
  - evidence-3
- id: eip1967
  storage: '0xf4d4e4ae7fd9cbafc24b9b0da2596260c8368314'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the EIP-1967 implementation slot is empty
  for:
  - upgradeable
- id: multicall
  source: '0xf4d4e4ae7fd9cbafc24b9b0da2596260c8368314'
  file: lib/solady/src/utils/Multicallable.sol
  line: 41
  has: delegatecall(gas(), address(), memPtr, calldataload(o), 0x00, 0x00)
  says: the delegatecall in the code targets the contract's own address
  for:
  - upgradeable
- id: user-submits
  source: '0xf4d4e4ae7fd9cbafc24b9b0da2596260c8368314'
  file: src/PaprController.sol
  lines:
  - 106
  - 110
  has: ReservoirOracleUnderwriter.OracleInfo calldata oracleInfo
  says: the borrower passes the oracle's signed price into its own removeCollateral call
  for:
  - action
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
  pattern: PQ-17
reviews:
- who: r-f4d4e4ae, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: refuted
  note: 'disagree: action: empty, but a notice must say what to do first; it should say: keep the oracle signer''s
    account free of real code (a 7702 delegation still works), since the signer cannot be replaced, or have users
    withdraw NFTs before it migrates (the card was edited after this answer)'
- who: reader-17, the reader who settled the row (also its author)
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PaprController accepts a signed oracle price only from one immutable key, 0xaeb1…75af, checked
    with ECDSA alone, and every way an NFT leaves (remove, borrow, liquidate) needs that price. If the key''s account
    takes real code, collateral NFTs stay locked: PQ-17 fixed-signer, a migration notice, INFORMATIONAL (was HIGH),
    impact funds-locked. upgradeable: no, backed by the empty EIP-1967 slot and a delegatecall used only for Multicallable
    self-calls. Corrections: the empty action now says to keep the oracle key free of real code, or have borrowers
    withdraw their NFTs, before it moves (the refuter''s objection); I dropped the unbacked project ''papr''. A
    candidate, since the key holder is unknown.'
- who: "reader-17"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: ecdsa, compare and immutable show prices must recover to the immutable oracleSigner; remove shows NFTs leave only with a signed price; eip1967 and multicall back upgradeable no"
  claims: "ab92fdf44663374bcb38fade72fdcee23f05d0002e42e352cbc7dd426597a149"
- who: "casparschwa:T-01a268eb-b31c-7271-9eeb-465fa927f9f1, Claude (Anthropic)"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: ecdsa, compare, immutable, inbytecode and remove settle it: borrowers submit a price that must recover to the immutable oracleSigner, and removeCollateral always needs one"
  claims: "4592b0e8d37491e7905750506e0a211dec478638e5a59413d7f7debc0f0ad7eb"
- who: "skylenet:T-01a2acf2-d469-75d4-b0f4-48fbd72a2d30, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 14 checks and the header facts re-ran ok, no other card covers it; the loser is not the key holder and no update, rescue or exit frees the funds: CRITICAL by R3/R4."
  claims: "dc6d32259046bdb9f289c6ab1d9d77aba206989b78a12f2b1548563ddd8cfc7b"
related: []
---

## What happens

This lender holds borrowers' NFTs and returns them only on a price signed by one oracle key fixed in its code, which the borrower submits in its call. If that key's account takes real code, prices fail and NFTs stay locked; warming does not help, and only the oracle's account could vouch.

## Evidence

- [underwritePriceForCollateral](https://etherscan.io/address/0xf4d4e4ae7fd9cbafc24b9b0da2596260c8368314#code) recovers the price signature with ECDSA and reverts unless it is the immutable oracleSigner.
- [removeCollateral](https://etherscan.io/address/0xf4d4e4ae7fd9cbafc24b9b0da2596260c8368314#code) asks for a signed price before it returns any NFT, even to a vault with no debt.
- The [oracle signer](https://etherscan.io/address/0xaeb1d03929bf87f69888f381e73fbf75753d75af) is an account with no code that has never sent a transaction.

## Reviewer notes

### Mechanism

underwritePriceForCollateral (ReservoirOracleUnderwriter.sol, lines 88-134) recovers an EIP-191-wrapped hash of the oracle message with ecrecover and reverts with IncorrectOracleSigner unless the result equals the immutable oracleSigner (line 65, set in the constructor). It then checks the message id, a 20-minute validity window and the quote currency. PaprController calls it in removeCollateral for the first item before any NFT is returned (lines 115-120), in _increaseDebt (lines 478-479, reached from increaseDebt, increaseDebtAndSell, onERC721Received and the swap callback), in startLiquidationAuction (lines 330-331) and in _auctionPurchaseUpdateVault when the vault still holds NFTs (lines 548-551). The owner functions (setPool, setFundingPeriod, setLiquidationsLocked, setAllowedCollateral) do not touch the signer, and the address is not a proxy: its only DELEGATECALL is Multicallable's call into its own address. At block 26,438,999 the signer 0xaeb1...75af has no code and nonce 0; the owner is a 3-of-4 Safe.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for a signer with code: underwritePriceForCollateral has none (lines 88-134).
- Ruled out: an upgrade or setter for the key: oracleSigner is immutable and is in the runtime code; the EIP-1967 slot is empty and the only delegatecall targets the contract itself (Multicallable line 41).
- Ruled out: a fixed gas amount: the recovery is Solidity's ecrecover builtin, which forwards all gas, so nothing breaks by itself under EIP-8151.
- Ruled out: a later re-check of a signature another party relies on: each oracle price is checked in the same call that uses it and expires after 20 minutes.
- Ruled out: a direct path to take an NFT back without a signed price: removeCollateral always asks for one; an auction already started can still be bought without one only when the vault holds no other NFT of that collection.

### Questions

- Who holds the oracle signing key 0xaeb1...75af (the papr team or the Reservoir oracle service), and does that service still sign price messages? The action depends on it; if no message is signed any more, the NFTs are already locked without any migration.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: #3445: kept with unfixed: third-party: borrowers submit the price signed by an oracle key fixed in code, and only the oracle's own account could vouch.
- 2026-12-25: INFORMATIONAL to CRITICAL by R3/R4 (the owner, 2026-12-25): others' funds lock, and nothing frees them.
