---
id: contract-a7e73607-7702-own-key-only
format: 2
title: Account's signatures stop counting if it takes its wallet logic as real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the holder installs this logic as real code; as an EIP-7702 delegation it keeps working.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa7e73607e23ef093b0883d00d539bdf0ab938ed5'
  code: decompiled
  code_url: code/0x1569ada3725584f72b3ad2107161961e4bab9e89d0753e2c8e6eed1f05ba524d.sol
  copies: 1
value:
  usd: 9
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
action: Keep the EIP-7702 delegation, or move to logic that accepts another key, before giving this account real
  code.
evidence_level: bytecode
checks:
- id: delegation
  code: '0xa7e73607e23ef093b0883d00d539bdf0ab938ed5'
  is: delegation
  target: '0xb7d0a95b9d049c2b796b303b15570fca168eaa01'
  says: the address is an account with an EIP-7702 delegation to the wallet logic
  for:
  - action
  - evidence-1
  - justification
  - what
  - whose
- id: nonce
  nonce: '0xa7e73607e23ef093b0883d00d539bdf0ab938ed5'
  is: 17
  says: the account has sent 17 transactions of its own, so it is a user's key
  for:
  - whose
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xa7e73607e23ef093b0883d00d539bdf0ab938ed5'
  is: '3487661377740808'
  says: the account holds about 0.0035 ETH
  for:
  - evidence-1
- id: erc1271
  selector: '0xb7d0a95b9d049c2b796b303b15570fca168eaa01'
  fn: isValidSignature(bytes32,bytes)
  says: the wallet logic answers ERC-1271 signature checks
  for:
  - evidence-2
  - what
- id: recover
  bytecode: '0xb7d0a95b9d049c2b796b303b15570fca168eaa01'
  has: 60015afa
  says: the logic calls the ecrecover precompile with all remaining gas
  for:
  - evidence-2
  - justification
  - what
- id: self-compare
  bytecode: '0xb7d0a95b9d049c2b796b303b15570fca168eaa01'
  has: 6001600160a01b03163014
  says: the recovered address is compared with the address the code runs at
  for:
  - action
  - evidence-2
  - justification
  - what
- id: magic
  bytecode: '0xb7d0a95b9d049c2b796b303b15570fca168eaa01'
  has: 630b135d3f60e11b
  says: on a match the logic returns the ERC-1271 magic value 0x1626ba7e
  for:
  - evidence-2
  - what
- id: relayer
  bytecode: '0xb7d0a95b9d049c2b796b303b15570fca168eaa01'
  has: 630a83aaa960e31b8152336004820152
  says: the batch function asks a registry isRelayer(msg.sender) instead of checking a signature
  for:
  - notes
- id: usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0xa7e73607e23ef093b0883d00d539bdf0ab938ed5'
  is: '2773085'
  says: the account holds 2.773085 USDT
  for:
  - evidence-1
- id: not-relayer
  call: '0xf5e7eb17a6b9185d872e3e5dbc4f50864bb3bbaf'
  fn: isRelayer(address)(bool)
  args:
  - '0xa7e73607e23ef093b0883d00d539bdf0ab938ed5'
  is: 'false'
  says: the account itself is not a relayer, so it cannot call the batch function
  for:
  - notes
- id: batch
  bytecode: '0xb7d0a95b9d049c2b796b303b15570fca168eaa01'
  has: 63cdd385f1
  says: the logic has the batch function 0xcdd385f1
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-a7e73607, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: severity/impact: PQ-20 says impact is funds-locked when the account holds value; it holds ~0.0035
    ETH and 2.77 USDT, so impact should be funds-locked, not liveness (the only other mover, the batch 0xcdd385f1,
    is open only to registry relayers, not the holder, and the card does not rely on it). (the card was edited after
    this answer)'
- who: reader-48, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: EIP-7702 account delegating to unverified logic whose isValidSignature accepts only the account''s
    own ECDSA key. INFORMATIONAL PQ-20 notice, not LOW. Refuter objected that impact should be funds-locked (0.0035
    ETH and 2.77 USDT held; the only other value path is a batch function that only listed relayers can call, not
    the holder): reader agreed and had the author set it with checks. Bytecode evidence, so a candidate.'
- who: "reader-48"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: node shows a 7702 delegation to 0xb7d0a95b whose isValidSignature recovers via the precompile and compares with ADDRESS before returning 0x1626ba7e; balances match"
  claims: "ed7dc1870277657c820e91cb3536193420033fa9db7aba61bda49a7411a3f5fb"
- who: "skylenet:T-01a2824c-d277-7730-9dc6-3e689894cfad, DeepSeek"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: second reading from the checks: The account is an EIP-7702 delegation to unverified wallet logic, and holds about 0.0035 ETH and 2.77 USDT. All 11 checks re-ran ok on the node at block 26,438,999."
  claims: "1d676285ad92ea9d3206b3ee247169cb302c099b6af306dceae038add1443692"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Facts and checks re-run on the node: copies is now 1, as no other address runs or delegates to this exact code at the block. Judgment unchanged."
  claims: "4746eb03db4bc8377e995c4b1e945f41b5fe49d32b030056f93b7e6088a26bda"
related: []
---

## What happens

This account delegates to wallet logic that confirms its signatures to other contracts only when its own ECDSA key signed. If the account takes this logic as real code, those signatures stop counting; an EIP-7702 delegation keeps working.

## Evidence

- The [account](https://etherscan.io/address/0xa7e73607e23ef093b0883d00d539bdf0ab938ed5) is an EIP-7702 delegation to unverified wallet logic, and holds about 0.0035 ETH and 2.77 USDT.
- The [logic's signature check](https://etherscan.io/address/0xb7d0a95b9d049c2b796b303b15570fca168eaa01#code) recovers the signer with ECDSA and accepts it only when it equals the account's own address.

## Reviewer notes

### Mechanism

The account (nonce 17) holds an EIP-7702 delegation to 0xb7d0a95b. In that code, isValidSignature (0x1626ba7e, entry 0x06bd) copies the signature, runs an ECDSA tryRecover that calls the precompile with all gas (0x0a99, PUSH1 1 GAS STATICCALL) and, when recovery succeeds, compares the result with ADDRESS (0x08b7); a match returns 0x1626ba7e, anything else 0xffffffff. No stored key or second signer stands beside it. Under EIP-8151 the account's own address still recovers while it holds a delegation; if it took this code as real code, recovery of its own address would return nothing and every ERC-1271 answer would be 0xffffffff, so permits and other off-chain signatures that contracts check through it stop counting. The only other path that moves value is batch function 0xcdd385f1, which requires that registry 0xf5e7eb17 answers isRelayer(msg.sender) (0x0922), then runs the packed calls and pays a fee through Permit2 transferFrom. The account is not a relayer, so with this logic as real code (and no own transactions, EIP-3607) the holder cannot move its ETH and USDT itself.

### Checks

- Header facts: this address alone, at block 26,438,999; no other account delegates to its delegate.
- Ruled out: a way for the holder to move its funds without its own signature: the batch function 0xcdd385f1 runs only for callers the registry lists as relayers, and isRelayer(account) is false at the block, so the holder depends on a relayer acting for it.
- Ruled out: a fault usable today through the relayer path: isRelayer returns false for an arbitrary address (0x...dead) at the block.
- Ruled out: a rated issue that breaks with nobody migrating: the recovery forwards all gas (GAS before STATICCALL), and the dossier lists no replays and no calls in 90 days.
- Ruled out: the logic run at its own address: its functions revert when ADDRESS equals the implementation, so only accounts that delegate to it use it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: confirmed by a reader of another model family (DeepSeek).
- 2026-12-24: copies 2 -> 1, every account on the delegate at block 26,438,999 (#3670).
