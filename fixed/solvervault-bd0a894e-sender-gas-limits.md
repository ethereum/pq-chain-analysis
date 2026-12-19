---
id: solvervault-bd0a894e-sender-gas-limits
format: 2
title: SolverVault executes sent with tight gas limits revert under EIP-8151
status: candidate
severity: LOW
justification: A whitelisted gas wallet sets each execute's gas limit; a real execute with about 640 gas to spare
  fails under EIP-8151.
category: breaks-at-activation
pattern: PQ-18
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xbd0a894e8f8919be0b9eb0f034d1db4e1ac415cf'
  name: SolverVault
  code: verified
  code_url: https://etherscan.io/address/0x057c47b5550b4a5db3d6b43f3d264135b5f76b27#code
  proxy_of: '0x057c47b5550b4a5db3d6b43f3d264135b5f76b27'
  copies: 4
  family: f2d6dbad3cf0b59e3e1f7ce70695ba42
  upgradeable: 'yes'
  admin: '0x1612c1db1e373019b35748e3e57bddef8a8c8fde'
value:
  usd: 30416
  whose: operator
  basis: held
activity:
  txs_90d: 2576
impact: liveness
action: Have the gas wallet that sends execute re-estimate its gas limits once EIP-8151 is active, or give them
  more margin before then.
evidence_level: executed
checks:
- id: gw-src
  source: '0x057c47b5550b4a5db3d6b43f3d264135b5f76b27'
  file: contracts/solverVault/SolverVault.sol
  line: 203
  has: require(gasWallets[msg.sender], 'Not gas wallet');
  says: execute accepts calls only from whitelisted gas wallets
  for:
  - action
  - evidence-1
  - justification
  - what
- id: verify-src
  source: '0x057c47b5550b4a5db3d6b43f3d264135b5f76b27'
  file: contracts/solverVault/SolverVault.sol
  line: 262
  has: require(ECDSA.recover(digest, signature) == signer, 'Bad signature');
  says: the recovered address must equal the stored signer
  for:
  - evidence-1
  - what
- id: ecr
  source: '0x057c47b5550b4a5db3d6b43f3d264135b5f76b27'
  file: ECDSA.sol
  line: 148
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA.recover uses the ecrecover precompile
  for:
  - evidence-1
  - what
- id: rec-gas
  bytecode: '0x057c47b5550b4a5db3d6b43f3d264135b5f76b27'
  has: 6020604051602081039080840390855afa
  says: 'the recovery is a STATICCALL to address 1 given GAS: no fixed gas amount'
  for:
  - action
  - what
- id: signer
  call: '0xbd0a894e8f8919be0b9eb0f034d1db4e1ac415cf'
  fn: signer()(address)
  is: '0xf8221a35d90558fedfeeb7272f8b8cc34d38cb6f'
  says: the stored signer is 0xf822...cb6f
  for:
  - evidence-1
  - what
- id: signer-code
  code: '0xf8221a35d90558fedfeeb7272f8b8cc34d38cb6f'
  is: empty
  says: the signer has no code, so its signatures recover today
  for:
  - evidence-1
  - what
- id: gw
  call: '0xbd0a894e8f8919be0b9eb0f034d1db4e1ac415cf'
  fn: gasWallets(address)(bool)
  args:
  - '0x74200a1b7654a79e4106e8b41385804ef3ef42e6'
  is: true
  says: 0x7420...42e6 is a whitelisted gas wallet of this vault
  for:
  - action
  - evidence-2
  - justification
- id: gw-code
  code: '0x74200a1b7654a79e4106e8b41385804ef3ef42e6'
  is: empty
  says: 'the gas wallet has no code: it sets its own transactions'' gas limits'
  for:
  - action
  - evidence-2
- id: tx-tight
  tx: '0x13df793bc9fb4dd9805ac19ad862f600d36930fad0001e7dae34fdabafe32b59'
  to: '0xbd0a894e8f8919be0b9eb0f034d1db4e1ac415cf'
  ok: true
  says: a real execute to this vault, limit 104,418, gasUsed 92,887, succeeded
  for:
  - evidence-2
  - justification
  - what
- id: r-today
  replay: '0x13df793bc9fb4dd9805ac19ad862f600d36930fad0001e7dae34fdabafe32b59'
  run: today
  ok: true
  says: the replay reproduces the real receipt, 92,887 gas
  for:
  - evidence-2
  - justification
  - what
- id: r-8151
  replay: '0x13df793bc9fb4dd9805ac19ad862f600d36930fad0001e7dae34fdabafe32b59'
  run: eip8151
  ok: false
  says: under EIP-8151 the same execute reverts after using 103,281 of its 104,418 gas
  for:
  - action
  - evidence-2
  - justification
  - what
- id: inventory
  source: '0x057c47b5550b4a5db3d6b43f3d264135b5f76b27'
  file: contracts/solverVault/SolverVault.sol
  line: 24
  has: Holds market-making inventory on one EVM chain.
  says: the vault holds the operator's market-making inventory
  for:
  - whose
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xbd0a894e8f8919be0b9eb0f034d1db4e1ac415cf'
  is: '647693376342180008'
  says: the vault holds about 0.648 ETH
  for:
  - whose
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0xbd0a894e8f8919be0b9eb0f034d1db4e1ac415cf'
  is: '23341170445'
  says: the vault holds 23,341.170445 USDC
  for:
  - whose
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: EIP-8151 adds 3,100 gas to a recovery of a cold address, 200 of a warm one
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-bd0a894e-gas, the row's refuter
  date: 2026-12-03
  by: ai-assisted
  verdict: refuted
  note: 'disagree: justification: ''11,531 spare'' is the after-refund figure. The execute earns 7,600 gas of refunds
    (4,800 for emptying the vault''s WETH balance, 2,800 for resetting the reentrancy guard), so before refunds
    it had only 3,931 to spare, and less inside the vault''s code behind the proxy''s delegatecall; the 3,100 a
    cold-signer recovery adds uses that up. Write: ''A whitelisted gas wallet sets each execute''s gas limit; a
    real execute with 3,931 gas to spare before refunds fails under EIP-8151.'' (what-2 m (the card was edited after
    this answer)'
- who: reader-2, the reader who settled the row (also its author)
  date: 2026-12-03
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 'kept: SolverVault proxy (4 addresses): execute, sent only by whitelisted gas wallets, requires an ECDSA
    signature from the stored signer 0xf822...cb6f (cold, +3,100), with no fixed gas. Execute 0x13df793b...2b59
    (limit 104,418; smallest passing about 103,778 by the reader''s eth_call) reverts under EIP-8151 alone. The
    gas wallet sets the limit. LOW PQ-18, liveness, operator inventory, candidate (no more-gas run). Refuter objected
    that the 11,531 spare was after 7,600 of refunds; the reader replaced it with the measured ~640 and resubmitted
    ACCEPTED.'
related: []
---

## What happens

SolverVault makes signed calls through execute, which a whitelisted gas wallet sends with the stored signer's ECDSA signature, recovered with no fixed gas amount. Under EIP-8151 a real execute with about 640 gas to spare (11,531 after refunds) reverts.

## Evidence

- [execute](https://etherscan.io/address/0x057c47b5550b4a5db3d6b43f3d264135b5f76b27#code) takes calls only from gas wallets and requires an ECDSA signature that recovers to the stored signer.
- [A real execute](https://etherscan.io/tx/0x13df793bc9fb4dd9805ac19ad862f600d36930fad0001e7dae34fdabafe32b59) that unwraps WETH succeeds today and reverts replayed under EIP-8151 at its gas wallet's limit of 104,418.

## Reviewer notes

### Mechanism

The proxy delegates to SolverVault 0x057c47b5...6b27. execute (SolverVault.sol, lines 194-223) requires gasWallets[msg.sender] (line 203), then _verify (lines 260-263) requires ECDSA.recover(digest, signature) == signer; ECDSA.recover calls ecrecover (ECDSA.sol line 148), a STATICCALL to address 1 given GAS, so the code fixes no gas amount. It then calls the target with Address.functionCallWithValue (line 237), which reverts when the inner call fails. The signer 0xf8221a35...cb6f has no code and its address is not touched before the recovery, so EIP-8151 charges the cold price, 3,100 more. Transaction 0x13df793b (block 26,432,886) is the gas wallet 0x74200a1b...42e6 calling execute to unwrap WETH (withdraw on 0xc02aaa39...6cc2), limit 104,418, gasUsed 92,887 after refunds. The fork engine reproduces its receipt today; under EIP-8151 it reverts after using 103,281 of its 104,418 gas, the pattern of an inner call starved of gas. No eip8151_more_gas run exists, so that more gas fixes it rests on the recovery being given all but 1/64 of the remaining gas.

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: a gas amount fixed in the code: the only recovery in execute is a STATICCALL to address 1 given GAS (bytes 0390855afa).
- Ruled out: another signature check in 0x13df793b: it is the gas wallet's direct call of execute, and its inner call is WETH's withdraw, which checks no signature.
- Ruled out: the family's other replay, 0x4c542c8e8ef40a56f6be10900e4b61517f6050254e2019d8c6879307acfe27e8, also reverts under EIP-8151 alone; its target 0x75220b7600c300005038432a0000f308e0000068 was not read here, so it is not cited.
- Ruled out: a claim about every execute: all 200 executes logged from block 26,424,067 to 26,438,819 came from 0x74200a1b...42e6 with limits 4.6% to 17.7% above gasUsed (7,113 to 28,173 gas spare); which of them fail depends on refunds and inner calls that no replay here measures.
- Ruled out: the signer's migration notice: if the signer's account takes real code its signatures stop counting; that is the separate row rotate-signer-before-migrating for this address, not folded here.
- Ruled out: the filed format-1 card says the transaction passes with more gas: no more-gas run is in this dossier, so this card stays a candidate.
- Ruled out: Margin: reader's eth_call of 0x13df793b at the block before: 103,778 is the smallest passing limit against 104,418 (about 640 spare); the 11,531 after refunds includes 7,600 of refunds. Not re-runnable.

### Questions

- Replay 0x13df793bc9fb4dd9805ac19ad862f600d36930fad0001e7dae34fdabafe32b59 with run eip8151_more_gas: the dossier has only its today and eip8151 runs, so how much more gas this execute needs under EIP-8151 is not measured.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-03: reviewed again and rewritten from checks that were re-run.
