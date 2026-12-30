---
id: rfqvaultexecutor-97caca78-solver-signer
format: 2
title: "One forged key empties this swap executor's USDC"
status: confirmed
severity: LOW
justification: "One forged key runs any call; the owner can switch the signer off and move the money out."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-29
block: 26732540
contract:
  address: "0x97caca78ac2a94c67643d07843f85afaa44a3ea5"
  name: "RFQVaultExecutor"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x97caca78ac2a94c67643d07843f85afaa44a3ea5#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xf76e73720ec93df7e823b755e10c38a877c34bd5"
value:
  usd: 73649
  whose: mixed
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Hand ownership to a post-quantum account, point the solver signer at an unusable address and move the money out."
evidence_level: executed
checks:
- id: rec
  source: '0x97caca78ac2a94c67643d07843f85afaa44a3ea5'
  file: src/executors/RFQVaultExecutor.sol
  line: 367
  has: staticcall(gas(), 0x01, ptr, 0x80, ptr, 0x20)
  says: _authenticate recovers the signature by a call to ecrecover
  for:
  - evidence-1
  - what
- id: match
  source: '0x97caca78ac2a94c67643d07843f85afaa44a3ea5'
  file: src/executors/RFQVaultExecutor.sol
  lines:
  - 317
  - 318
  has: if (signer != _authenticate(messageHash, signature)) {
  says: the recovered address must equal the stored SOLVER_SIGNER
  for:
  - evidence-1
  - justification
- id: use-actions
  source: '0x97caca78ac2a94c67643d07843f85afaa44a3ea5'
  file: src/executors/RFQVaultExecutor.sol
  line: 168
  has: _verifyAndMarkNonce(messageHash, signature, nonce);
  says: performActions runs its calls only after the signer check
  for:
  - evidence-1
  - what
- id: setter
  source: '0x97caca78ac2a94c67643d07843f85afaa44a3ea5'
  file: src/executors/RFQVaultExecutor.sol
  lines:
  - 204
  - 207
  has: function setSolverSigner(address _solverSigner) external onlyOwner {
  says: the owner replaces the signer with setSolverSigner
  for:
  - evidence-3
  - action
  - justification
- id: owner
  call: '0x97caca78ac2a94c67643d07843f85afaa44a3ea5'
  fn: owner()(address)
  is: '0xf76e73720ec93df7e823b755e10c38a877c34bd5'
  says: the owner is 0xf76e...4bd5
  for:
  - evidence-3
- id: signer
  call: '0x97caca78ac2a94c67643d07843f85afaa44a3ea5'
  fn: solverSigner()(address)
  is: '0xf76e73720ec93df7e823b755e10c38a877c34bd5'
  says: the solver signer is the same address
  for:
  - evidence-3
- id: signer-code
  code: '0xf76e73720ec93df7e823b755e10c38a877c34bd5'
  is: empty
  says: the signer and owner has no code at the block
  for:
  - notes
- id: rescue
  source: '0x97caca78ac2a94c67643d07843f85afaa44a3ea5'
  file: src/executors/RFQVaultExecutor.sol
  lines:
  - 228
  - 234
  has: RescueFundsLib.rescueFunds(token_, rescueTo_, amount_);
  says: the owner can move tokens or ETH out without a signature
  for:
  - evidence-3
  - action
  - justification
- id: switch-off
  call: "0x97caca78ac2a94c67643d07843f85afaa44a3ea5"
  data: "0x444eac45000000000000000000000000000000000000000000000000000000000000dead"
  from: "0xf76e73720ec93df7e823b755e10c38a877c34bd5"
  is: "0x"
  says: "the owner can point the signer at an address nobody has a key for"
  for: [justification, action, evidence-3]
- id: owner-exit
  call: "0x97caca78ac2a94c67643d07843f85afaa44a3ea5"
  data: "0x6ccae054000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb4800000000000000000000000000000000000000000000000000000000000a77b00000000000000000000000000000000000000000000000000000001126b1c8a5"
  from: "0xf76e73720ec93df7e823b755e10c38a877c34bd5"
  is: "0x"
  says: "the owner moves the USDC out without a signature"
  for: [justification, action, evidence-3]
- id: nominate
  call: "0x97caca78ac2a94c67643d07843f85afaa44a3ea5"
  data: "0x5b94db27000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0xf76e73720ec93df7e823b755e10c38a877c34bd5"
  is: "0x"
  says: "the owner can name a contract as the next owner"
  for: [action]
- id: held
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: balanceOf(address)(uint256)
  args: ["0x97caca78ac2a94c67643d07843f85afaa44a3ea5"]
  is: 73663629477
  says: "the contract's USDC, 6 decimals"
  for: [evidence-2]
- id: taken
  call: "0x00000000000000000000000000000000000a77ac"
  data: "0x00000000"
  override:
    "0x00000000000000000000000000000000000a77ac":
      code: "0x36600557005b62000204620000775f395f5f620002045f5f7397caca78ac2a94c67643d07843f85afaa44a3ea55af16200003b573d5f5f3e3d5ffd5b620000246200027b5f3960205f620000245f5f73a0b86991c6218b36c1d19d4a2e9eb0ce3606eb485af162000072573d5f5f3e3d5ffd5b60205ff3875083e2000000000000000000000000000000000000000000000000000000003ade68b10000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000018000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000044a9059cbb00000000000000000000000000000000000000000000000000000000000a77ac0000000000000000000000000000000000000000000000000000001126b1c8a50000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000416ca4a4ea547ff256ea1322987eb7d4f8aa024f258c36122db9a32740a648d36e019b758ae9cb1922d51c9a79176201925a2d4e66a7766b081a1241ef3b03eac01b0000000000000000000000000000000000000000000000000000000000000070a0823100000000000000000000000000000000000000000000000000000000000a77ac"
    "0x97caca78ac2a94c67643d07843f85afaa44a3ea5":
      stateDiff:
        "0x0000000000000000000000000000000000000000000000000000000000000002": "0x00000000000000000000000057bf419acd70a6502d4612f80726234a094a6bf3"
  is: "0x0000000000000000000000000000000000000000000000000000001126b1c8a5"
  says: "with a test key as solver signer, its signature sends the contract's whole USDC to the attacker"
  for: [what, evidence-2, justification]
- id: other-key
  call: "0x00000000000000000000000000000000000a77ac"
  data: "0x00000000"
  override:
    "0x00000000000000000000000000000000000a77ac":
      code: "0x36600557005b62000204620000775f395f5f620002045f5f7397caca78ac2a94c67643d07843f85afaa44a3ea55af16200003b573d5f5f3e3d5ffd5b620000246200027b5f3960205f620000245f5f73a0b86991c6218b36c1d19d4a2e9eb0ce3606eb485af162000072573d5f5f3e3d5ffd5b60205ff3875083e2000000000000000000000000000000000000000000000000000000003ade68b10000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000018000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000044a9059cbb00000000000000000000000000000000000000000000000000000000000a77ac0000000000000000000000000000000000000000000000000000001126b1c8a5000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041860af49329789611ec26aca6ec45d50202ca6f6edd7696016d6d02ba47700aa27a7b5913be1d6af5831f310b2f941654e6de60a7882ae25f4909a04aaa25922d1b0000000000000000000000000000000000000000000000000000000000000070a0823100000000000000000000000000000000000000000000000000000000000a77ac"
    "0x97caca78ac2a94c67643d07843f85afaa44a3ea5":
      stateDiff:
        "0x0000000000000000000000000000000000000000000000000000000000000002": "0x00000000000000000000000057bf419acd70a6502d4612f80726234a094a6bf3"
  reverts: true
  says: "the same call signed by a key the contract does not trust is refused"
  for: [evidence-2]
- id: not-listed
  call: "0x00000000000000000000000000000000000a77ac"
  data: "0x00000000"
  override:
    "0x00000000000000000000000000000000000a77ac":
      code: "0x36600557005b62000204620000775f395f5f620002045f5f7397caca78ac2a94c67643d07843f85afaa44a3ea55af16200003b573d5f5f3e3d5ffd5b620000246200027b5f3960205f620000245f5f73a0b86991c6218b36c1d19d4a2e9eb0ce3606eb485af162000072573d5f5f3e3d5ffd5b60205ff3875083e2000000000000000000000000000000000000000000000000000000003ade68b10000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000018000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000044a9059cbb00000000000000000000000000000000000000000000000000000000000a77ac0000000000000000000000000000000000000000000000000000001126b1c8a50000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000416ca4a4ea547ff256ea1322987eb7d4f8aa024f258c36122db9a32740a648d36e019b758ae9cb1922d51c9a79176201925a2d4e66a7766b081a1241ef3b03eac01b0000000000000000000000000000000000000000000000000000000000000070a0823100000000000000000000000000000000000000000000000000000000000a77ac"
  reverts: true
  says: "without the test key in the signer's place, the same call is refused"
  for: [notes]
- id: off-then-out
  call: "0xf76e73720ec93df7e823b755e10c38a877c34bd5"
  data: "0x00000000"
  override:
    "0xf76e73720ec93df7e823b755e10c38a877c34bd5":
      code: "0x62000024620000a75f395f5f620000245f5f7397caca78ac2a94c67643d07843f85afaa44a3ea55af162000035573d5f5f3e3d5ffd5b62000064620000cb5f395f5f620000645f5f7397caca78ac2a94c67643d07843f85afaa44a3ea55af16200006b573d5f5f3e3d5ffd5b620000246200012f5f3960205f620000245f5f73a0b86991c6218b36c1d19d4a2e9eb0ce3606eb485af1620000a2573d5f5f3e3d5ffd5b60205ff3444eac45000000000000000000000000000000000000000000000000000000000000dead6ccae054000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb4800000000000000000000000000000000000000000000000000000000000a77b00000000000000000000000000000000000000000000000000000001126b1c8a570a0823100000000000000000000000000000000000000000000000000000000000a77b0"
  is: "0x0000000000000000000000000000000000000000000000000000001126b1c8a5"
  says: "after the owner switches the signer off, it still moves all the USDC out"
  for: [justification, action, notes]
- id: owner-live
  nonce: "0xf76e73720ec93df7e823b755e10c38a877c34bd5"
  min: 439
  says: "the owner is a live account, 439 transactions sent"
  for: [notes, action]
- id: customers
  source: "0x97caca78ac2a94c67643d07843f85afaa44a3ea5"
  file: "RFQVaultExecutor.sol"
  lines: [65, 77]
  has: "function receiveERC20("
  says: "anyone pays tokens in for a quote"
  for: [whose]
- id: inventory
  source: "0x97caca78ac2a94c67643d07843f85afaa44a3ea5"
  file: "RFQVaultExecutor.sol"
  line: 102
  has: "/// @notice Swap vault inventory then transfer swap output to the receiver."
  says: "the vault also trades from its operator's own inventory"
  for: [whose]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-29
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2c2d6-4cac-74ca-a8a6-c5a00e618e71, Claude"
  date: 2026-12-30
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every claim holds: performActions is open and checks SOLVER_SIGNER (317); the owner, the same no-code key, switches it off and rescues the USDC (off-then-out)"
  claims: "2b3bcd2486ad31842a2af90145aa81d3b8873fcdd9509fbb2c49e20a468fce43"
related: [rfqvaultexecutor-97caca78-rotate-signer-before-migrating]
---

## What happens

This contract holds stablecoins for swaps and runs whatever its one solver key signs with ECDSA. Anyone may submit the call. A quantum attacker who recovers that key sends its 73,664 USDC to itself.

## Evidence

- [performActions](https://etherscan.io/address/0x97caca78ac2a94c67643d07843f85afaa44a3ea5#code) is open to any caller. The recovered address must equal the stored solver signer, and then any calls run.
- In a simulation, one test key as solver signer sends all 73,663 USDC of [the contract](https://etherscan.io/address/0x97caca78ac2a94c67643d07843f85afaa44a3ea5) to the attacker; another key is refused.
- The [owner](https://etherscan.io/address/0xf76e73720ec93df7e823b755e10c38a877c34bd5), today the same key, can replace the signer and move every token out without a signature.

## Reviewer notes

### Mechanism

performActions (RFQVaultExecutor.sol 160) hashes the chain, the contract, a nonce and a list of calls, recovers the signer (367), compares it with SOLVER_SIGNER (317) and makes the calls. fulfil and refund pay on the same key.

setSolverSigner (204) and rescueFunds (228) check only the owner. With the signer at an address nobody has a key for, no forged signature counts, and the owner still moves the money: one operator's setting, LOW. The owner is the same key today, so ownership has to move first.

### Checks

- eth_getCode at block 26,732,540: 5,158 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,732,540: 0xf76e73720ec93df7e823b755e10c38a877c34bd5
- Sourcify for 0x97caca78ac2a94c67643d07843f85afaa44a3ea5: verified, name RFQVaultExecutor
- value at block 26,732,540: 0.00 ETH + 4 priced tokens = $73,649

### History

- 2026-12-29: scaffolded by tools/new_finding.py at block 26732540.
- 2026-12-29: judgment and checks written for #209: this contract had only a migration notice.
- 2026-12-29: the census's point on #6511, checked here too: ran the switch and the withdrawal in one sequence; LOW holds.
