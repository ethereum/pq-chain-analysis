---
id: contract-7246999f-signed-shortcut-lost
format: 2
title: Contract's signatures stop if its owner key moves to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the owner key moves to real code; the owner can still act by calling the contract
  directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7246999fd1bab15b4ac7d1a23c3abeed63c51b86'
  code: bytecode
  code_url: https://etherscan.io/address/0x7246999fd1bab15b4ac7d1a23c3abeed63c51b86#code
  proxy_of: '0x02f56bf179e0af6fdb5de68b6692cd195930d265'
  copies: 1
  upgradeable: 'yes'
  admin: '0x641208b5ce7642931cb6f48f9590d5ae7dee22bd'
value:
  usd: 576
  whose: operator
  basis: held
activity:
  txs_90d: 58
impact: liveness
action: Act through the owner's direct calls instead of signatures before moving the owner account to real code.
evidence_level: bytecode
checks:
- id: selector
  selector: '0x02f56bf179e0af6fdb5de68b6692cd195930d265'
  fn: isValidSignature(bytes32,bytes)
  says: the implementation has isValidSignature
  for:
  - what
- id: recover
  bytecode: '0x02f56bf179e0af6fdb5de68b6692cd195930d265'
  has: 60015afa
  says: the code calls the ecrecover precompile with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: owner
  bytecode: '0x02f56bf179e0af6fdb5de68b6692cd195930d265'
  has: 7f0000000000000000000000005dd10b2c9333a8aadf3bc58a966ae4524dea011d
  says: the recovered signer is compared with an owner address fixed in the code
  for:
  - evidence-1
  - justification
  - what
- id: answer
  call: '0x7246999fd1bab15b4ac7d1a23c3abeed63c51b86'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  args:
  - '0xabababababababababababababababababababababababababababababababab'
  - '0x1111111111111111111111111111111111111111111111111111111111111111222222222222222222222222222222222222222222222222222222222222221b'
  is: '0xffffffff'
  says: a signature by another key is refused through the proxy
  for:
  - what
- id: owner-eoa
  code: '0x5dd10b2c9333a8aadf3bc58a966ae4524dea011d'
  is: empty
  says: the owner account has no code at the block
  for:
  - notes
- id: admin-owner
  call: '0x641208b5ce7642931cb6f48f9590d5ae7dee22bd'
  fn: owner()(address)
  is: '0x9F8102b1bB05785BaD2874f2C7B1aaea4c6D976a'
  says: the proxy admin is owned by a Safe that can upgrade the implementation
  for:
  - notes
- id: owner-direct-call
  call: '0x7246999fd1bab15b4ac7d1a23c3abeed63c51b86'
  data: '0x3d006abd00000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000080000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x5dd10b2c9333a8aadf3bc58a966ae4524dea011d'
  is: 0x
  says: the owner's direct batch-call function runs from the owner
  for:
  - action
  - justification
  - what
  - whose
- id: other-direct-call
  call: '0x7246999fd1bab15b4ac7d1a23c3abeed63c51b86'
  data: '0x3d006abd00000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000080000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dEaD'
  reverts_with: '0xc2aadfcc'
  says: the same function is refused to anyone but the owner
  for:
  - action
  - justification
  - what
  - whose
- id: direct-batch
  selector: '0x02f56bf179e0af6fdb5de68b6692cd195930d265'
  fn: arbitraryCallsWithEthCheck(address[],bytes[],uint256)
  says: the owner-gated function's selector (matching cast sig exactly) is present in the implementation
  for:
  - what
- id: usdt-balance
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x7246999fd1bab15b4ac7d1a23c3abeed63c51b86'
  is: '232562542'
  says: the address itself holds the USDT, confirming the value is its own, not a copy's
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-7246999f, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: refuted
  note: 'disagree: pattern: the owner keeps the same acts by direct owner-only calls (batch call, approve, transfer),
    so this is PQ-19, not PQ-17; justification and action: no upgrade is needed; the migrated owner acts directly,
    and only the gasless signed path is lost; whose: every exit of funds is owner-only, so the money is the operator''s,
    not unestablished (the card was edited after this answer)'
- who: reader-24, the reader who settled the row (also its author)
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Proxy (implementation 0x02f56bf1, unverified): isValidSignature accepts only an owner constant in
    the code (0x5dd10b2c, plain), recovered with all gas; the owner makes the same calls directly (arbitraryCallsWithEthCheck
    0x3d006abd: succeeds from the owner, reverts for others), so a migrated owner loses only the signed path: moved
    from signer-upgrade-only LOW to signed-shortcut-lost, INFORMATIONAL PQ-19. The refuter''s objections (the author
    had PQ-17, an upgrade action and no whose) are corrected: whose = operator (it holds 232.56 USDT, moved only
    by the owner).'
- who: "reader-24"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Node checks show isValidSignature compares ecrecover with constant owner 0x5dd1..011d (EOA), and owner-only arbitraryCallsWithEthCheck runs for the owner and reverts for others"
  claims: "69a747fd9d8db9dbe90d25824b4a651ef73755c3628116fc01861a7294870afb"
related: []
---

## What happens

This contract answers signature checks for itself only when ECDSA recovers one owner address written into its code. If the owner moves its account to real code, every such check fails, but it can still make the same calls directly; a 7702 delegation keeps working.

## Evidence

- The [implementation's bytecode](https://etherscan.io/address/0x02f56bf179e0af6fdb5de68b6692cd195930d265#code) recovers the signer and compares it with a fixed owner address.

## Reviewer notes

### Mechanism

The proxy delegates to an unverified implementation. Its isValidSignature (0x1626ba7e) takes a 65-byte signature (64-byte compact also handled), rejects a high s, calls the ecrecover precompile with all remaining gas (PUSH1 0x01, GAS, STATICCALL at 0x27e7), and compares the result with the constant 0x5dd10b2c9333a8aadf3bc58a966ae4524dea011d (PUSH32 at 0x270a), returning 0x1626ba7e on a match and 0xffffffff otherwise. The owner address is a constant in the code, so no function changes it; the proxy admin (a ProxyAdmin owned by a 3-of-4 Safe) can upgrade the implementation. The same constant gates the owner-only functions, which the owner calls directly.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a fixed gas amount: the recovery forwards all gas (GAS before STATICCALL).
- Ruled out: a setter for the signer: the owner is a PUSH32 constant in the bytecode, not storage.
- Ruled out: the owner already having code: it is an account without code at the block, with 116 transactions.
- Ruled out: a direct-call equivalent of the signed approval (PQ-19): the owner-only functions exist, but the bytecode does not show one that authorises the same orders, so it stays PQ-17.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
