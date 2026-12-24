---
id: contract-12e092c6-7702-own-key-only
format: 2
title: Account's ETH locks if it takes its own-key logic as real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; as an EIP-7702 delegation it keeps working.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x12e092c6a76a8213b37184cbd6ea74ca0b362bb4'
  code: decompiled
  code_url: code/0x9cfdee84c68720daa23af38b0e5c9470b23193aa96f89903717b5cbe091c3ef4.sol
  copies: 121
  family: '0xadd465a3aefa70c0b1d1da0b0d3dc942f21312fd51afa0e9d040c1b4a357c584'
value:
  usd: 15
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
action: Move the account's ETH out, or keep the EIP-7702 delegation, before the account takes real code.
evidence_level: bytecode
checks:
- id: deleg
  code: '0x12e092c6a76a8213b37184cbd6ea74ca0b362bb4'
  target: '0xe6c3b02fe5b9f521c677fa4251927892cb970b05'
  says: the account's code is an EIP-7702 delegation to this logic, which EIP-8151 still recovers
  is: delegation
  for:
  - evidence-3
  - justification
  - what
  - whose
- id: nonce
  nonce: '0x12e092c6a76a8213b37184cbd6ea74ca0b362bb4'
  says: 'the account''s nonce is 1, taken by its delegation: it has sent no transaction of its own'
  is: 1
  for:
  - notes
  - whose
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x12e092c6a76a8213b37184cbd6ea74ca0b362bb4'
  says: the account holds 0.008134 ETH
  is: '8134427786170782'
  for:
  - evidence-3
  - what
  - whose
- id: cnt
  call: '0x12e092c6a76a8213b37184cbd6ea74ca0b362bb4'
  fn: nonce()(uint256)
  says: 'the logic''s batch counter reads 1: one batch has run'
  is: '1'
  for:
  - evidence-3
- id: logs
  logs: '0x12e092c6a76a8213b37184cbd6ea74ca0b362bb4'
  topic: '0x280bb3599696acbf79fb8ffcde81a57337b52500f789600fbb1cff9b4cbaba39'
  from: 24124995
  to: 24124995
  count: 1
  says: that one batch ran in block 24,124,995, the block of the delegation (event BatchExecuted)
  for:
  - evidence-3
- id: sigcheck
  bytecode: '0xe6c3b02fe5b9f521c677fa4251927892cb970b05'
  has: 3073ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff1614
  says: after recovering the signer, the code compares it with the address it runs at (ADDRESS) and reverts if they
    differ
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecp
  bytecode: '0xe6c3b02fe5b9f521c677fa4251927892cb970b05'
  has: 6000600188888888604051600081526020016040526040516108c794939291906114f5565b6020604051602081039080840390855afa1580156108e9573d6000803e3d6000fd5b50
  says: the signer is recovered by the precompile at address 1, called with all remaining gas
  for:
  - evidence-1
  - what
- id: selfonly
  bytecode: '0xe6c3b02fe5b9f521c677fa4251927892cb970b05'
  has: 3073ffffffffffffffffffffffffffffffffffffffff163373ffffffffffffffffffffffffffffffffffffffff1614
  says: the other batch function compares the caller with the address it runs at (ADDRESS) and reverts otherwise
  for:
  - action
  - evidence-2
  - justification
  - what
- id: disp
  bytecode: '0xe6c3b02fe5b9f521c677fa4251927892cb970b05'
  has: 806312065fe0146100465780633f707e6b14610071578063affed0e01461008d578063b7941ce2146100b857610044565b5b00
  says: the dispatcher has four functions (balance, batch by the account, counter, batch by signature) and an empty
    fallback
  for:
  - what
- id: no1271
  selector: '0xe6c3b02fe5b9f521c677fa4251927892cb970b05'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the logic has no ERC-1271 function
  for:
  - evidence-2
  - what
- id: junk
  call: '0x12e092c6a76a8213b37184cbd6ea74ca0b362bb4'
  from: '0x2222222222222222222222222222222222222222'
  data: '0xb7941ce20000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000011b00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: Invalid signature
  says: a signature that does not recover to the account is refused
  for:
  - evidence-1
  - what
- id: stranger
  call: '0x12e092c6a76a8213b37184cbd6ea74ca0b362bb4'
  from: '0x2222222222222222222222222222222222222222'
  data: '0x3f707e6b00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: Invalid authority
  says: a caller other than the account cannot run the direct batch function
  for:
  - evidence-2
  - what
- id: selfcall
  call: '0x12e092c6a76a8213b37184cbd6ea74ca0b362bb4'
  from: '0x12e092c6a76a8213b37184cbd6ea74ca0b362bb4'
  data: '0x3f707e6b00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000'
  says: the account itself can run the direct batch function
  is: 0x
  for:
  - action
  - evidence-2
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - justification
  - what
- id: eip3607
  ref: https://github.com/ethereum/EIPs/blob/3e56771ce1ee7ebfcbe1dac119a6b71da89c46b6/EIPS/eip-3607.md
  says: an account with real code cannot send transactions
  for:
  - action
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-12e092c6, the row's refuter
  date: 2026-12-06
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-3, the reader who settled the row (also its author)
  date: 2026-12-06
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Account''s ETH locks if it takes its own-key logic as real code. This account runs batch-execute
    logic through an EIP-7702 delegation, which keeps working. The logic runs a batch for a signature that recovers
    to the account itself, or for a call from the account itself. As real code the account could not sign or send
    (EIP-3607): its 0.008 ETH would lock. Move the account''s ETH out, or keep the EIP-7702 delegation, before the
    account takes real code. INFORMATIONAL PQ-20 (candidate), kept from the old entry. Refuter agree. Reader (overnight
    rule): whose set to null (no check shows whose money it is).'
- who: "skylenet:T-01a2824c-d277-7730-9dc6-3e689894cfad, DeepSeek"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: second reading from the checks: The delegate's code compares the recovered signer with its own address and reverts otherwise. All 15 checks re-ran ok on the node at block 26,438,999."
  claims: "0d44ac941fa2cb087f9388fda2f8b927519234e8a2c4e3c541dab9f8f43f9b4c"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Facts and checks re-run on the node: copies is now 121, the accounts on the delegate at block 26,438,999, each read on the node and in its list. Judgment unchanged."
  claims: "0ebf58d1d270001d213439fd3b7afc6cd554ed93617e2f2efc532c702a628b6d"
related: []
---

## What happens

This account runs batch-execute logic through an EIP-7702 delegation, which keeps working. The logic runs a batch for a signature that recovers to the account itself, or for a call from the account itself. As real code the account could not sign or send (EIP-3607): its 0.008 ETH would lock.

## Evidence

- The [delegate's code](https://etherscan.io/address/0xe6c3b02fe5b9f521c677fa4251927892cb970b05#code) compares the recovered signer with its own address and reverts otherwise.
- The [same code](https://etherscan.io/address/0xe6c3b02fe5b9f521c677fa4251927892cb970b05#code) has no ERC-1271 function; its direct batch function accepts only the account itself.
- The [account](https://etherscan.io/address/0x12e092c6a76a8213b37184cbd6ea74ca0b362bb4) delegates to it, holds 0.008 ETH and ran one batch, in [this transaction](https://etherscan.io/tx/0xbd4afbe16ce596e39138a6a92cf543d7563ac8b068675194c2162a94ce3a0158).

## Reviewer notes

### Mechanism

The address is an EOA (nonce 1) whose code is the EIP-7702 indicator to unverified logic 0xe6c3...0b05 (5,488 bytes; read from bytecode and a decompiler's output). Its dispatcher has four functions: getBalance, a batch run by the account itself, the counter, and a batch run with a signature. The signed batch hashes the calls and the counter, recovers the signer with ecrecover (precompile 1, all gas) and reverts 'Invalid signature' unless it equals address(this). The direct batch reverts 'Invalid authority' unless msg.sender == address(this), which needs a transaction from the account's own key. Every call in either batch is made by the account. As real code the account recovers to nothing and cannot send (EIP-3607), so neither path runs and its ETH stays.

### Checks

- Header facts: this address alone, at block 26,438,999; 121 accounts delegate to this code.
- Ruled out: erc1271 / other key: the logic has no isValidSignature and no stored key (one storage slot, the counter); the signer is compared only with address(this).
- Ruled out: breaks-by-itself: ecrecover gets all remaining gas, no fixed amount; the account is a delegation, which EIP-8151 still recovers.
- Ruled out: direct-path: the direct batch needs the account to send a transaction itself, which real code cannot do.
- Ruled out: unused-implementation: this is a live delegated account (nonce 1, 0.008 ETH), not the logic. 121 other addresses run the same delegation; they are their own rows.
- Ruled out: recoveries-seen: the dossier's recovery at block 24,124,995 is the EIP-7702 authorization this account signed (type-4 transaction 0xbd4afbe1, 4 accounts), not a recovery by this logic.
- Ruled out: dormant: no call in the 90 days to the block (dossier); one batch ever (counter 1); it holds $15 of ETH and no tokens.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-06: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: confirmed by a reader of another model family (DeepSeek).
- 2026-12-24: copies 122 -> 121, every account on the delegate at block 26,438,999 (#3670).
