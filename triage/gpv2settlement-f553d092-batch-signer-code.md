---
id: gpv2settlement-f553d092-batch-signer-code
format: 2
title: "CoW solvers lose a whole batch when one order signer takes code"
status: candidate
severity: HIGH
justification: "One signer taking code reverts the whole settlement; the solver pays; the fix is new settlement software."
category: voided-by-migration
pattern: PQ-23
study:
as_of: 2026-12-18
block: 26654100
contract:
  address: "0xf553d092b50bdcbdded1a99af2ca29fbe5e2cb13"
  name: "GPv2Settlement"
  project: cow-protocol
  label:
  code: verified
  code_url: https://etherscan.io/address/0xf553d092b50bdcbdded1a99af2ca29fbe5e2cb13#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: 
value:
  usd: 3176
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Deploy a settlement that skips an order whose signer has code, and move solvers to it."
evidence_level: source
checks:
- id: settle-loop
  source: "0xf553d092b50bdcbdded1a99af2ca29fbe5e2cb13"
  file: src/contracts/GPv2Settlement.sol
  lines: [310, 313]
  has: "for (uint256 i = 0; i < trades.length; i++) { GPv2Trade.Data calldata trade = trades[i]; recoverOrderFromTrade(recoveredOrder, tokens, trade);"
  says: "the settlement recovers every trade's order signer in one loop, with no catch"
  for: [what, evidence-1]
- id: reverts
  source: "0xf553d092b50bdcbdded1a99af2ca29fbe5e2cb13"
  file: src/contracts/GPv2Settlement.sol
  line: 286
  has: "This method reverts if processing of any single trade fails."
  says: "the loop is documented to revert the whole settlement when one trade fails"
  for: [what, evidence-2, justification]
- id: recover
  source: "0xf553d092b50bdcbdded1a99af2ca29fbe5e2cb13"
  file: src/contracts/mixins/GPv2Signing.sol
  lines: [118, 120]
  has: "Scheme signingScheme = GPv2Trade.extractOrder(trade, tokens, order); (bytes32 orderDigest, address owner) = recoverOrderSigner(order, signingScheme, trade.signature);"
  says: "each trade's signing scheme and signature go to recoverOrderSigner"
  for: [what, evidence-1]
- id: schemes
  source: "0xf553d092b50bdcbdded1a99af2ca29fbe5e2cb13"
  file: src/contracts/mixins/GPv2Signing.sol
  lines: [147, 150]
  has: "if (signingScheme == Scheme.Eip712) { owner = recoverEip712Signer(orderDigest, signature); } else if (signingScheme == Scheme.EthSign) {"
  says: "the EIP-712 and eth_sign schemes take the order owner from the ECDSA recovery"
  for: [what]
- id: ecdsa
  source: "0xf553d092b50bdcbdded1a99af2ca29fbe5e2cb13"
  file: src/contracts/mixins/GPv2Signing.sol
  lines: [198, 199]
  has: "signer = ecrecover(message, v, r, s); require(signer != address(0), \"GPv2: invalid ecdsa signature\");"
  says: "a zero recovery from ecrecover reverts with the invalid-signature reason"
  for: [what, evidence-2, justification]
- id: only-solver
  source: "0xf553d092b50bdcbdded1a99af2ca29fbe5e2cb13"
  file: src/contracts/GPv2Settlement.sol
  lines: [87, 88]
  has: "modifier onlySolver { require(authenticator.isSolver(msg.sender), \"GPv2: not a solver\");"
  says: "only an allowlisted solver may call settle; the solver is msg.sender and pays the gas"
  for: [what, action, notes]
- id: authenticator
  call: "0xf553d092b50bdcbdded1a99af2ca29fbe5e2cb13"
  fn: "authenticator()(address)"
  is: "0x02073540567fa1eabcbf74c2f7e6f9029ca7d800"
  says: "the settlement names its solver allowlist contract"
  for: [what, notes]
- id: solver
  call: "0x02073540567fa1eabcbf74c2f7e6f9029ca7d800"
  fn: "isSolver(address)(bool)"
  args: ["0x385B508f94f34D5b48530359C272Bb1c9CBEF448"]
  is: true
  says: "a recent caller of settle is an allowlisted solver"
  for: [notes]
- id: recent-settle
  tx: "0xad83af971d27f996a0754fa4d8101771de03d20f10aca6e716dc9a740cfec6d4"
  to: "0xf553d092b50bdcbdded1a99af2ca29fbe5e2cb13"
  ok: true
  says: "the settlement is in use: a solver's settle transaction succeeded"
  for: [notes, evidence-3]
- id: no-proxy
  storage: "0xf553d092b50bdcbdded1a99af2ca29fbe5e2cb13"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: 0
  says: "the EIP-1967 implementation slot is empty: not a proxy"
  for: [upgradeable, action]
- id: delegate-reverts
  source: "0xf553d092b50bdcbdded1a99af2ca29fbe5e2cb13"
  file: src/contracts/mixins/StorageAccessible.sol
  lines: [89, 97]
  has: "function simulateDelegatecallInternal( address targetContract, bytes memory calldataPayload ) external returns (bytes memory response) { bool success; // solhint-disable-next-line avoid-low-level-calls (success, response) = targetContract.delegatecall(calldataPayload); revertWith(abi.encodePacked(response, success)); }"
  says: "the only delegatecall reverts its state changes; no upgrade function exists"
  for: [upgradeable, action, notes]
- id: team
  ref: "https://github.com/cowprotocol/contracts/blob/52941c88971c47897b1ddbfdf51850d93cd5b9a7/README.md"
  says: "CoW Protocol's own repository names the protocol and holds the settlement source"
  for: [project]
sources:
- who: "skylenet:T-01a27a5c-783c-71be-b028-1f5e0e953bfd"
  date: 2026-12-18
  by: ai-assisted
  verdict: reported
reviews:
- who: "casparschwa:T-01a26d95-1c32-75d0-b6c0-99ee58636d99, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: refuted
  note: "refuted as filed (HIGH, funds-loss): the order owner can already make its pending order revert a settlement without migrating, so migrating adds nothing (AGENTS.md, protocol-change categories: a migration notice at most). invalidateOrder (GPv2Settlement.sol 252-256) lets the owner set filledAmount to the maximum, which the next settle refuses ('GPv2: order filled', 219 and the partial-fill checks after 397); revoking its allowance or moving the sell token makes safeTransferFrom revert (GPv2Transfer.sol 112). settle is onlySolver (87-88): the solver sends and would bear the gas of a reverted settlement, but no user funds move and a migrated owner keeps trading by re-signing as Eip1271 or PreSign (GPv2Signing.sol 151-155, 276-296; setPreSignature 81). The vouch would not help the solver (it is the owner's code), and a warm signer is moot (ecrecover gets all gas). Proposed: re-rate as a migration notice with impact liveness, or remove as not affected; a question for the lead."
related: []
---

## What happens

CoW solvers settle batches of user-signed orders. Under EIP-8151 ecrecover returns nothing for a signer whose account has real code, so one such order makes the recovery revert; the whole settlement fails and the solver pays for the transaction.

## Evidence

- settle() loops over the batch and recoverOrderFromTrade() takes each order's owner from ecrecover; a zero recovery reverts the whole call ([source](https://etherscan.io/address/0xf553d092b50bdcbdded1a99af2ca29fbe5e2cb13#code)).
- computeTradeExecutions() reverts the whole settlement when any single trade fails ([source](https://etherscan.io/address/0xf553d092b50bdcbdded1a99af2ca29fbe5e2cb13#code)).
- A solver's settle() transaction succeeded on 2026-12-17 ([tx](https://etherscan.io/tx/0xad83af971d27f996a0754fa4d8101771de03d20f10aca6e716dc9a740cfec6d4)).

## Reviewer notes

### Mechanism

settle (GPv2Settlement.sol 121-143) is onlySolver (87-88) and calls computeTradeExecutions (294-323), which loops over trades (310) and calls recoverOrderFromTrade for each (313); the loop reverts if any trade fails (286-287). recoverOrderFromTrade (GPv2Signing.sol 111-129) reads the trade's signing scheme and calls recoverOrderSigner (141-157): Eip712 and EthSign go through ecdsaRecover (173-200), which calls ecrecover (198) and requires a non-zero signer (199); Eip1271 calls the owner's isValidSignature. Under EIP-8151 ecrecover returns empty output for an account with real code (empty code and an EIP-7702 delegation indicator still pass), so an EIP-712 or eth_sign order whose signer has taken real code reverts the whole settlement. The solver cannot make that signer vouch: the vouch is written by the signer's own code in the same transaction. The settlement is not a proxy (EIP-1967 slot 0); its only delegatecall is simulateDelegatecallInternal, which reverts its state changes (StorageAccessible.sol 89-97), so a fix is a new settlement deployment. The solver allowlist is the authenticator 0x02073540567fa1eabcbf74c2f7e6f9029ca7d800; a recent settle caller 0x385B508f94f34D5b48530359C272Bb1c9CBEF448 is an allowlisted solver (solver), and its settle transaction succeeded (recent-settle).

### Checks

- Header facts: scaffolded by tools/new_finding.py at block 26,654,100; verified GPv2Settlement; no proxy; holds $3,176 in 32 priced tokens; owner() and admin() give no answer.
- Who submits and pays: only an allowlisted solver may call settle (only-solver, authenticator, solver); the solver is msg.sender and pays the gas of a reverted settlement.
- Ruled out: a skip path in the loop; it has no try/catch and the source says it reverts if any single trade fails (reverts).
- Ruled out: an upgrade path; the EIP-1967 slots are empty and the only delegatecall reverts (no-proxy, delegate-reverts).
- Scan: Sourcify's verified-contract names for settlement-like names, then Blockscout transaction history for use; this address has no row in review/ and no finding or triage entry.

### Questions

- Whose the $3,176 of priced tokens held at the block is (accumulated fees or user funds) was not read.

### History

- 2026-12-18: scaffolded by tools/new_finding.py at block 26654100.
- 2026-12-18: filed as a candidate from the discovery scan of #3425.
