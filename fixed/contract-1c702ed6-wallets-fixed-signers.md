---
id: contract-1c702ed6-wallets-fixed-signers
format: 2
title: BitGo-pattern wallet locks its USDC once all its fixed signers take real code
status: candidate
severity: INFORMATIONAL
justification: A signer with real code still approves by calling; funds lock only once every stored signer has real
  code.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1c702ed653839d129e711e274ca93448534d70dc'
  code: decompiled
  code_url: code/0xee8c7977e2173988e6865da1e56baff5f11fce552a57a07f2b98698da108e44d.sol
  copies: 204
  family: 4f4d8eda74154e53e18cf778c91fcf5a
  upgradeable: 'no'
value:
  usd: 21642
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
action: Move the USDC to a wallet with changeable signers before every signer's account has taken real code.
evidence_level: bytecode
checks:
- id: dispatch
  bytecode: '0x1c702ed653839d129e711e274ca93448534d70dc'
  has: 60003560e01c80637df73e271161004e5780637df73e2714610153578063a0b7967b14610173578063abe3219c14610196578063fc0f392d146101b057600080fd5b806339125215146100ce57806339cd88a3146100ee578063736c0d5b1461010e57600080fd5b366100c957341561
  says: the dispatcher lists seven functions; none other than activateSafeMode writes storage
  for:
  - what
- id: gate
  bytecode: '0x1c702ed653839d129e711e274ca93448534d70dc'
  has: 5b6101ce3361054c565b6101f25760405163217a40d360e01b81523360048201526024015b60405180910390fd
  says: the relayed spend checks a stored flag for the caller and reverts with the caller's own address if it is
    false
  for:
  - action
  - justification
  - what
- id: selfcheck
  bytecode: '0x1c702ed653839d129e711e274ca93448534d70dc'
  has: 6107728161054c565b61079a5760405163bf18af4360e01b81526001600160a01b03821660048201526024016101e9565b336001600160a01b038216036107ce57604051637d72139b60e01b81526001600160a01b03821660048201526024016101e9
  says: the recovered second signature must also pass the stored-flag check and must differ from the caller
  for:
  - action
  - justification
  - what
- id: gateno
  call: '0x1c702ed653839d129e711e274ca93448534d70dc'
  data: '0x391252150000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000002540be3ff000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000e000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001b'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: '0x217a40d3'
  says: a relayed spend from a non-signer address reverts at the caller gate, naming that address
  for:
  - evidence-1
  - justification
  - what
- id: gateself
  call: '0x1c702ed653839d129e711e274ca93448534d70dc'
  data: '0x391252150000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000002540be3ff000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000e000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001b'
  from: '0x1c702ed653839d129e711e274ca93448534d70dc'
  reverts_with: '0x217a40d3'
  says: the same call from the wallet's own address (not a signer) reverts the same way
  for:
  - evidence-1
  - justification
  - what
- id: mystery
  call: '0x1c702ed653839d129e711e274ca93448534d70dc'
  data: '0x39cd88a3000000000000000000000000dddddddddddddddddddddddddddddddddddddddd'
  from: '0x000000000000000000000000000000000000dead'
  reverts: true
  says: the other unresolved function reverts for every caller and argument tried
  for:
  - notes
- id: no1271a
  selector: '0x1c702ed653839d129e711e274ca93448534d70dc'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks the second signer through ERC-1271
  for:
  - what
- id: no1271b
  selector: '0x1c702ed653839d129e711e274ca93448534d70dc'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: nor through the legacy ERC-1271 selector
  for:
  - what
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x1c702ed653839d129e711e274ca93448534d70dc'
  is: '21647681574'
  says: the wallet holds 21,647.68 USDC
  for:
  - evidence-2
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x1c702ed653839d129e711e274ca93448534d70dc'
  is: '0'
  says: the wallet holds no ETH
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews:
- who: r-1c702ed6, the row's refuter
  date: 2026-11-30
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-1, the reader who settled the row (also its author)
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: BitGo-style wallet: a signer approves by calling, a second signer by ECDSA signature; signers
    fixed. Re-rated HIGH to INFORMATIONAL, PQ-17 (first settled as PQ-19; the reader converted it before filing
    after the PR #36 verifier rejected PQ-19 for this family twice: every payout still needs a recovered signature
    and the wallet locks once all signers have real code, which PQ-19 excludes). Refuter agreed with the mechanism.'
- who: "casparschwa:T-01a26d95-1c32-75d0-b6c0-99ee58636d99, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the signers lose; a signer sends the transaction itself (it is checked as msg.sender, not recovered) and first calls the co-signing signer's wallet, which vouches for its signature."
related: []
---

## What happens

This wallet pays out when a fixed signer calls directly and a different signer's ECDSA signature is recovered. Calling only checks a stored flag, unaffected by the change; the other signer's signature fails once migrated, though a delegation still counts. Funds lock once every signer has real code.

## Evidence

- [The wallet's code](https://etherscan.io/address/0x1c702ed653839d129e711e274ca93448534d70dc#code) reverts a relayed spend from a non-signer caller, naming the caller in its own revert data.
- [The wallet](https://etherscan.io/address/0x1c702ed653839d129e711e274ca93448534d70dc) holds 21,647.68 USDC and no ETH.

## Reviewer notes

### Mechanism

Unverified code, read from the disassembly (heimdall fails to decompile the two functions that matter; their logic is read directly from the opcodes, cross-checked by calling them). The dispatcher lists seven functions: a relayed spend (0x39125215, matching BitGo's sendMultiSig(address,uint256,bytes,uint256,uint256,bytes) ABI), a second function (0x39cd88a3) that reverts unconditionally for every caller and argument tried (empirically confirmed, not reachable), two read-only duplicates of a signer-flag mapping (signers/isSigner), getNextSequenceId, safeMode and activateSafeMode. The spend function first checks a stored boolean flag for msg.sender (not a signature) and reverts with a custom error carrying the caller's own address when it is false; past that gate it builds the EIP-191 message hash for the call's parameters, recovers one ECDSA signature from the trailing calldata, and reverts with a different custom error unless the recovered address is also flagged a signer, and a third when it equals the caller. Neither this address's balance nor its nonce-1 (a contract creation only) show any other activity: no real spend has ever reached it, so the actual stored signer addresses are not visible on chain here. No function in the dispatcher writes the signer-flag mapping: the five SSTOREs in the runtime code only toggle a reentrancy-guard slot and the safeMode flag.

### Checks

- Header facts: this address alone, at block 26,438,999; 204 addresses run this code.
- Ruled out: an ERC-1271 or code-size path for the second signer: neither ERC-1271 selector is in the code.
- Ruled out: a way to replace a signer: of the seven dispatcher functions, only activateSafeMode and the reentrancy guard write storage, and neither touches the signer-flag mapping; the remaining function (0x39cd88a3) reverts for every caller and argument tried, so it cannot be a setter.
- Ruled out: an upgrade: the tool reads this address as not a proxy; the dispatcher has no delegatecall.
- Ruled out: a fixed gas amount for the recovery: a dedicated precompile call is built from a freshly hashed message, not a constant-gas inline path; no replay is listed for this family to measure it against.
- Ruled out: the caller substituting for the missing signature on its own: calling only checks the stored flag for msg.sender, never recovers msg.sender's own signature, so a migrated caller's call still succeeds; only the second signer's signature is at risk.
- Ruled out: that this card speaks for every copy: the 203 other addresses running this code have their own signer sets and balances; each in use is its own row.

### Questions

- Which addresses this wallet flagged as signers at deployment (the constructor/init event, unreadable here): the address has never sent or received a call, so no recovery or replay names them.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
