---
id: contract-794c60af-custody-wallets-fixed-signers
format: 2
title: Wallet with fixed signers locks funds if all three move to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if signers move their accounts to real code; two signers can first move the funds out.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x794c60af4541a30e6c7e9684c96331b1d55e282f'
  code: bytecode
  code_url: https://etherscan.io/address/0x794c60af4541a30e6c7e9684c96331b1d55e282f#code
  copies: 83
  family: 6e908382fcad6bef9b51edcc38f32eae
  upgradeable: 'no'
value:
  usd: 194665
  basis: held
activity: {}
impact: funds-locked
action: Before all signers move to real code, have one signer send the funds, with another's signature, to a wallet
  whose signers can change.
evidence_level: bytecode
checks:
- id: dispatch
  bytecode: '0x794c60af4541a30e6c7e9684c96331b1d55e282f'
  has: 632079fb9a1461011d5780637df73e271461018a578063959f9114146101e557806397f6c448146101fc57806398f44b9a146102dc578063a0b7967b146103a3578063abe3219c146103ce575b
  says: the code has seven functions, none of which writes the signers
  for:
  - justification
  - what
- id: callersigner
  bytecode: '0x794c60af4541a30e6c7e9684c96331b1d55e282f'
  has: 5b60006108903361043b565b151561089b57600080fd5b
  says: a send reverts unless the caller is a signer
  for:
  - action
  - evidence-1
  - justification
  - what
- id: otherthancaller
  bytecode: '0x794c60af4541a30e6c7e9684c96331b1d55e282f'
  has: 5b3373ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff161415610b3557600080fd5b
  says: the recovered signer must differ from the caller
  for:
  - action
  - evidence-1
  - justification
  - what
- id: recover
  bytecode: '0x794c60af4541a30e6c7e9684c96331b1d55e282f'
  has: 60206040516020810390808403906000865af11580
  says: the signature goes to the ecrecover precompile with all remaining gas
  for:
  - evidence-1
  - what
- id: no1271a
  selector: '0x794c60af4541a30e6c7e9684c96331b1d55e282f'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - what
- id: no1271b
  selector: '0x794c60af4541a30e6c7e9684c96331b1d55e282f'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: nor through the legacy ERC-1271 selector
  for:
  - what
- id: s0
  call: '0x794c60af4541a30e6c7e9684c96331b1d55e282f'
  fn: signers(uint256)(address)
  args:
  - 0
  is: '0xa77a720aa6cdc73f2a72faaaf49a2b75613a1402'
  says: signer 0
  for:
  - action
  - what
- id: s1
  call: '0x794c60af4541a30e6c7e9684c96331b1d55e282f'
  fn: signers(uint256)(address)
  args:
  - 1
  is: '0x61238e7fe866164f51150dfe18af7c50042134d6'
  says: signer 1
  for:
  - action
  - what
- id: s2
  call: '0x794c60af4541a30e6c7e9684c96331b1d55e282f'
  fn: signers(uint256)(address)
  args:
  - 2
  is: '0x33b7e0a953d8bc91a961abd00b38921c852e561d'
  says: signer 2
  for:
  - action
  - what
- id: s3
  call: '0x794c60af4541a30e6c7e9684c96331b1d55e282f'
  fn: signers(uint256)(address)
  args:
  - 3
  reverts: true
  says: there is no fourth signer
  for:
  - what
- id: c0
  code: '0xa77a720aa6cdc73f2a72faaaf49a2b75613a1402'
  is: empty
  says: signer 0 has no code
  for:
  - evidence-2
  - what
- id: c1
  code: '0x61238e7fe866164f51150dfe18af7c50042134d6'
  is: empty
  says: signer 1 has no code
  for:
  - evidence-2
  - what
- id: c2
  code: '0x33b7e0a953d8bc91a961abd00b38921c852e561d'
  is: empty
  says: signer 2 has no code
  for:
  - evidence-2
  - what
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x794c60af4541a30e6c7e9684c96331b1d55e282f'
  is: '107873734921000000000'
  says: the wallet holds about 107.87 ETH
  for:
  - what
- id: seq
  call: '0x794c60af4541a30e6c7e9684c96331b1d55e282f'
  fn: getNextSequenceId()(uint256)
  is: '13'
  says: the next sequence id is 13
  for:
  - evidence-2
- id: seqold
  call: '0x794c60af4541a30e6c7e9684c96331b1d55e282f'
  fn: getNextSequenceId()(uint256)
  at: 24000000
  is: '13'
  says: it was already 13 at block 24,000,000, so no send since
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
- who: "reader-53"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks show seven functions, none writing the signers, three fixed code-less signers, ecrecover-only recovery with no ERC-1271, 107.87 ETH held: a PQ-17 notice."
  claims: "5334a809ef70fa64cd6e6dd829260580a378f603823a8e1e701b38e8c888250e"
- who: "casparschwa:T-01a26d95-1c32-75d0-b6c0-99ee58636d99, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the signers lose; a signer sends the transaction itself (it is checked as msg.sender, not recovered) and first calls the co-signing signer's wallet, which vouches for its signature."
related: []
---

## What happens

This wallet holds 107.9 ETH and sends it when one of its three signers calls it with another signer's ECDSA signature. No function changes the signers. Once all three move to real code, the funds lock; an EIP-7702 delegation keeps working.

## Evidence

- [The wallet's code](https://etherscan.io/address/0x794c60af4541a30e6c7e9684c96331b1d55e282f#code) requires the caller to be a signer and recovers a second signer with ECDSA.
- [The three signers](https://etherscan.io/address/0xa77a720aa6cdc73f2a72faaaf49a2b75613a1402) have no code at the block, and the wallet's sequence id is 13, unchanged since block 24,000,000.

## Reviewer notes

### Mechanism

Unverified code, same bytecode hash as the parent card's wallet (0x11651291...). Seven functions: signers(uint256), isSigner, safe mode, two send functions, next sequence id, safeMode. Each send requires isSigner(caller), sends the second signer's signature to ecrecover with all remaining gas, and requires the recovered address to be a signer other than the caller. Signer array written only at deployment; no delegatecall.

### Checks

- Header facts: this address alone, at block 26,438,999; 83 addresses run this code.
- Ruled out: an ERC-1271 path for signers with code: neither ERC-1271 selector is in the code.
- Ruled out: a way to replace signers: the dispatcher has no function that writes them.
- Ruled out: copies: 82 more addresses run this code; this card covers this address only; its signers differ from the parent's.

### Questions

- Who owns the 107.9 ETH is not shown by any check, so whose is left empty.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
