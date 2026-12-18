---
id: contract-d3404b80-wallets-fixed-signers
format: 2
title: Two-of-three wallet locks if all its fixed signers move to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if every signer moves its account to real code; the signers can empty the wallet first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd3404b802da24324ff557effeb3110dfa7411db2'
  code: bytecode
  code_url: https://etherscan.io/address/0xd3404b802da24324ff557effeb3110dfa7411db2#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
action: Move funds out of this wallet before all three signers move their accounts to real code.
evidence_level: bytecode
checks:
- id: dispatch
  bytecode: '0xd3404b802da24324ff557effeb3110dfa7411db2'
  has: 80630dcd7a6c146101335780632079fb9a146101fa5780632da034091461026757806339125215146102ca5780637df73e27146103b7578063a0b7967b14610412578063a68a76cc1461043d578063abe3219c14610494578063fc0f392d146104c3575b
  says: 'the dispatcher''s nine functions: sends, signer reads, forwarders and safe mode; none sets the signers'
  for:
  - action
  - justification
  - what
- id: send
  selector: '0xd3404b802da24324ff557effeb3110dfa7411db2'
  fn: sendMultiSig(address,uint256,bytes,uint256,uint256,bytes)
  says: the code has sendMultiSig
  for:
  - notes
- id: ecrecover
  bytecode: '0xd3404b802da24324ff557effeb3110dfa7411db2'
  has: 60206040516020810390808403906000865af1158015610e07573d6000803e3d6000fd
  says: the recovery calls precompile 1 forwarding all remaining gas and reverts if the call fails
  for:
  - action
  - evidence-1
  - justification
  - what
- id: pair
  bytecode: '0xd3404b802da24324ff557effeb3110dfa7411db2'
  has: 5b610cfe81610ad5565b1515610d0957600080fd5b3373ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff161415610d4257600080fd
  says: the recovered address must be a signer (isSigner) and must differ from the caller
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xd3404b802da24324ff557effeb3110dfa7411db2'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - what
- id: no-1271-legacy
  bytecode: '0xd3404b802da24324ff557effeb3110dfa7411db2'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - what
- id: len
  storage: '0xd3404b802da24324ff557effeb3110dfa7411db2'
  slot: '0x0'
  is: '0x0000000000000000000000000000000000000000000000000000000000000003'
  says: the signers array holds three addresses
  for:
  - evidence-2
  - justification
  - what
- id: s0
  call: '0xd3404b802da24324ff557effeb3110dfa7411db2'
  fn: signers(uint256)(address)
  args:
  - 0
  is: '0x5e3E050F8E629361455D08E3be79626C22eFB8b2'
  says: the first signer
  for:
  - evidence-2
- id: s1
  call: '0xd3404b802da24324ff557effeb3110dfa7411db2'
  fn: signers(uint256)(address)
  args:
  - 1
  is: '0xd806e43b6de32Ab34f01aF04560C7D90de171208'
  says: the second signer
  for:
  - evidence-2
- id: s2
  call: '0xd3404b802da24324ff557effeb3110dfa7411db2'
  fn: signers(uint256)(address)
  args:
  - 2
  is: '0x23CbA22D888BAEDCBc6d01E7eaea249C9828a54A'
  says: the third signer
  for:
  - evidence-2
- id: c0
  code: '0x5e3e050f8e629361455d08e3be79626c22efb8b2'
  is: empty
  says: the first signer has no code
  for:
  - evidence-2
- id: c1
  code: '0xd806e43b6de32ab34f01af04560c7d90de171208'
  is: empty
  says: the second signer has no code
  for:
  - evidence-2
- id: c2
  code: '0x23cba22d888baedcbc6d01e7eaea249c9828a54a'
  is: empty
  says: the third signer has no code
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
  pattern: PQ-17
reviews:
- who: r-d3404b80, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-19, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: HIGH to INFORMATIONAL PQ-17: WalletSimple-style bytecode, signers fixed; locks only if all three
    signers migrate. Author and refuter agree; verify_card accepted.'
- who: "reader-19"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Node checks settle it: ecrecover and signer-pair bytes present, no 1271 selectors, 3 codeless signers in slot 0; runtime SSTOREs only at 0xc3e/0xeed/0xf54, none writes signers"
  claims: "40ead9727bd9398206453b7b75ef5a953781676dbe565f559fb02db330596500"
- who: "casparschwa:T-01a268eb-b31c-7271-9eeb-465fa927f9f1, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the three fixed signers lose, and one of them sends the transaction: sendMultiSig/sendMultiSigToken require the caller to be a signer (CALLER into isSigner, disassembly 0x070f/0x07e1 -> 0x0ad5) and recover a different signer (check pair, 0x0d0a-0x0d42), whose wallet the sending signer calls first so it vouches; the payout CALL forwards all gas to any address (0x096b GAS CALL), so nothing else locks."
related: []
---

## What happens

This wallet sends funds when one of its three signers calls it with an ECDSA signature from another signer. No function replaces the three signers. A signer whose account takes real code can no longer sign; an EIP-7702 delegation keeps working. If all three take real code, nothing can leave.

## Evidence

- The [contract code](https://etherscan.io/address/0xd3404b802da24324ff557effeb3110dfa7411db2#code) recovers the second signer with ECDSA and requires it to be a signer other than the caller.
- The [contract](https://etherscan.io/address/0xd3404b802da24324ff557effeb3110dfa7411db2#readContract) holds three signers, all accounts without code.

## Reviewer notes

### Mechanism

Unverified bytecode of the BitGo WalletSimple shape. The dispatcher has nine functions: sendMultiSig, sendMultiSigToken, signers, flushForwarderTokens, isSigner, getNextSequenceId, createForwarder, safeMode, activateSafeMode. sendMultiSig and sendMultiSigToken call a verify routine (0xca4): it recovers the other signer from a 65-byte signature by calling precompile 1 with all remaining gas (0xd4f-0xe07), requires the caller to be a signer, the recovered address to be a signer (isSigner loops over the signers array in slot 0, 0xad5), and the two to differ (0xd0a-0xd42). The only SSTOREs in the runtime write the safeMode flag (slot 1, 0xc3e) and the sequence-id window (slots 2-11, 0xeed); the third is inside the embedded forwarder creation code. No function writes slot 0, so the three signers set at construction cannot change. A send passes while at least one signer whose account has no real code signs and another signer calls; the caller may itself have real code. When all three have real code, no recovery returns a signer and no send can pass.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for signers with code: neither isValidSignature selector is in the code.
- Ruled out: a setter or upgrade: the nine selectors in the dispatcher include none, and no runtime SSTORE writes the signers array (slot 0); the contract has no DELEGATECALL.
- Ruled out: a direct path without a signature: flushForwarderTokens only pulls tokens from the wallet's forwarders into the wallet itself, and activateSafeMode only restricts sends to the signers; neither moves funds out.
- Ruled out: the forwarders this wallet created (its nonce is 138) send funds to the wallet and check no signature; what they hold was not read.
- Ruled out: the old HIGH rating: nothing breaks unless the key holders move their own accounts to real code, so this is a migration notice. The old note said it locks once more than one signer has code; a send still passes with two signers on real code if the third signs.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
