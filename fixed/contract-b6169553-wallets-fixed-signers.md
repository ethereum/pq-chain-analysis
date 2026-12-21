---
id: contract-b6169553-wallets-fixed-signers
format: 2
title: Three-signer wallet holding 1,000 ETH locks if its signers move to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the signers move their own accounts to real code; nothing can replace them first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb61695537801cdb6ada7390d44e887c9db7dd87d'
  code: decompiled
  code_url: code/0xee12d9bc86955687e2230b905b003362cb90234bd39bc0a93483b16a2bb5f39a.sol
  copies: 7
  family: 29604666b40451f1783453750caae470
  upgradeable: 'no'
value:
  usd: 1804578
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
action: Move the funds to a wallet whose signers can be replaced before any signer moves its account to real code.
evidence_level: bytecode
checks:
- id: functions
  bytecode: '0xb61695537801cdb6ada7390d44e887c9db7dd87d'
  has: 63ffffffff7c01000000000000000000000000000000000000000000000000000000006000350416632079fb9a81146101175780632da034091461014b5780637df73e2714610172578063a0b7967b146101a7578063a68a76cc146101ce578063abe3219c146101e3578063f4ea099d146101f8578063fc0f392d146102ea578063ff30dd4f146102ff57
  says: nine functions exist; none adds, removes or replaces a signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: send-fn
  selector: '0xb61695537801cdb6ada7390d44e887c9db7dd87d'
  fn: sendMultiSig(address,uint256,bytes,uint256,uint256,bytes,bytes)
  says: the code has the two-signature ETH transfer function
  for:
  - notes
- id: two-sigs
  bytecode: '0xb61695537801cdb6ada7390d44e887c9db7dd87d'
  has: 61062792508c9150859050878a610980565b91506106358a84868a610980565b9050610640866109f256
  says: sendMultiSig runs the signature check twice before it stores the sequence id
  for:
  - evidence-1
  - justification
  - what
- id: is-signer
  bytecode: '0xb61695537801cdb6ada7390d44e887c9db7dd87d'
  has: 5b6109c881610479565b15156109d357600080fd
  says: the recovered address must be in the signer list, else the call reverts
  for:
  - evidence-1
  - justification
  - what
- id: not-caller
  bytecode: '0xb61695537801cdb6ada7390d44e887c9db7dd87d'
  has: 5b600160a060020a0381163314156109e957600080fd
  says: the recovered address must differ from the caller, so a signer calling directly does not count as a signature
  for:
  - what
- id: full-gas
  bytecode: '0xb61695537801cdb6ada7390d44e887c9db7dd87d'
  has: 60019360a0808501949193601f19840193928390039091019190865af1
  says: the recovery call to address 1 forwards all remaining gas
  for:
  - notes
- id: signer-count
  storage: '0xb61695537801cdb6ada7390d44e887c9db7dd87d'
  slot: '0x0'
  is: 3
  says: the signer list holds three signers
  for:
  - justification
  - what
- id: signer-0
  call: '0xb61695537801cdb6ada7390d44e887c9db7dd87d'
  fn: signers(uint256)(address)
  args:
  - 0
  is: '0x77b1d308d6317c95bcbf927c60196af8780f18c1'
  says: first signer
  for:
  - notes
- id: signer-1
  call: '0xb61695537801cdb6ada7390d44e887c9db7dd87d'
  fn: signers(uint256)(address)
  args:
  - 1
  is: '0x7fbcddfc95bb0dd7e15db7d44d1eed2ea1daa118'
  says: second signer
  for:
  - notes
- id: signer-2
  call: '0xb61695537801cdb6ada7390d44e887c9db7dd87d'
  fn: signers(uint256)(address)
  args:
  - 2
  is: '0x9d858f0fc75f8ba95aa7e520c29d507c0108c99e'
  says: third signer
  for:
  - notes
- id: code-0
  code: '0x77b1d308d6317c95bcbf927c60196af8780f18c1'
  is: empty
  says: the first signer has no code at the block
  for:
  - notes
- id: code-1
  code: '0x7fbcddfc95bb0dd7e15db7d44d1eed2ea1daa118'
  is: empty
  says: the second signer has no code at the block
  for:
  - notes
- id: code-2
  code: '0x9d858f0fc75f8ba95aa7e520c29d507c0108c99e'
  is: empty
  says: the third signer has no code at the block
  for:
  - notes
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xb61695537801cdb6ada7390d44e887c9db7dd87d'
  is: '1000010000000000000000'
  says: the wallet holds 1,000.01 ETH
  for:
  - action
  - what
- id: safe-mode
  call: '0xb61695537801cdb6ada7390d44e887c9db7dd87d'
  fn: safeMode()(bool)
  is: false
  says: safe mode is off, so transfers may go to any address
  for:
  - notes
- id: no-proxy
  storage: '0xb61695537801cdb6ada7390d44e887c9db7dd87d'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - notes
- id: signer0-nonce
  nonce: '0x77b1d308d6317c95bcbf927c60196af8780f18c1'
  is: 0
  says: the first signer has sent no transactions
  for: [notes]
- id: signer1-nonce
  nonce: '0x7fbcddfc95bb0dd7e15db7d44d1eed2ea1daa118'
  is: 0
  says: the second signer has sent no transactions
  for: [notes]
- id: signer2-nonce
  nonce: '0x9d858f0fc75f8ba95aa7e520c29d507c0108c99e'
  is: 0
  says: the third signer has sent no transactions
  for: [notes]
- id: next-sequence
  call: '0xb61695537801cdb6ada7390d44e887c9db7dd87d'
  fn: getNextSequenceId()(uint256)
  is: 5
  says: the sequence tracker has advanced beyond its initial value of one
  for: [notes]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-b6169553, the row's refuter
  date: 2026-12-08
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-10, the reader who settled the row
  date: 2026-12-08
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified BitGo-style multisig wallet holding 1,000 ETH (one of 7 copies of its code, each rated
    alone): sendMultiSig needs two ECDSA recoveries, each checked against a fixed array of three signers set at
    deployment; no function adds, removes or replaces a signer, no proxy. Re-rated from HIGH to INFORMATIONAL, PQ-17
    (wallets-fixed-signers): nothing breaks unless the signers move their own accounts to real code, which is a
    migration notice (AGENTS.md); impact funds-locked, since enough migrated signers lock the ETH. A candidate on
    bytecode evidence (decompiled code linked); whose funds not established. The three signers have no code and
    have never sent a transaction (presumed live). The refuter agreed with every part. Not in this row: the wallet''s
    exposure to a quantum computer (PQ-12) is a separate issue.'
- who: "reader-10"
  date: 2026-12-08
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Node at 26438999: all bytecode fragments present, 3 codeless signers, 1000.01 ETH, runtime SSTOREs only safe mode and sequence ids, so signers cannot be replaced"
  claims: "abe6129c67cb6da5673796f6e933246b2bbb3ffa19627c90ec570383b9c766c3"
- who: "skylenet:T-01a25ad7-9948-701d-aed5-6bc66b39c13b, OpenAI GPT"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Pinned reads show three codeless signers and 1,000.01 ETH; runtime gates ETH withdrawal on recovery against immutable signers, with no alternative exit after all signers take real code."
  claims: "97bdae009d5ac6c5757507e8f563a0bccde965cab7c245dea9cd24381ad245ed"
- who: "vs77bb:bc-359c56e1-feab-522e-aa5b-67ecb16b0717"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "fixed: One signer can submit the send after the other two signers' wallets vouch for their signatures in that transaction. Both recovered addresses must differ from the caller."
related: []
---

## What happens

This wallet holds 1,000 ETH and sends it only with ECDSA signatures that recover to its three signers. A signer whose account takes real code stops counting, and no function replaces a signer, so enough such signers lock the funds. An EIP-7702 delegation keeps working.

## Evidence

- The [wallet's code](https://etherscan.io/address/0xb61695537801cdb6ada7390d44e887c9db7dd87d#code) checks two recovered signatures per transfer against its signer list.
- Its [nine functions](https://etherscan.io/address/0xb61695537801cdb6ada7390d44e887c9db7dd87d#code) include none that adds, removes or replaces a signer.

## Reviewer notes

### Mechanism

Unverified code, read from the bytecode (a decompiler's reading as a lead). sendMultiSig(address,uint256,bytes,uint256,uint256,bytes,bytes) (0xf4ea099d) and sendMultiSigToken (0xff30dd4f) each run the signature check twice (0x0980, at 0x0623/0x0631 and 0x08b6/0x08c3). That check recovers an address with the precompile at address 1 forwarding all gas (0x0b1a), requires it to be in the signer array at slot 0 (isSigner, 0x0479, at 0x09c4), and requires it to differ from the caller (0x09de); then a sequence id is stored and the ETH call goes out with all gas (0x06b4). Slot 0 holds three signers, all without code at the block and with nonce 0. The runtime writes storage only at slot 1 (safe mode, 0x0808) and slots 2-11 (sequence ids, 0x0a94); the dispatcher has nine selectors (signers, flushForwarderTokens, isSigner, getNextSequenceId, createForwarder, safeMode, sendMultiSig, activateSafeMode, sendMultiSigToken), none of which sets a signer. The fallback only accepts ETH and logs it. No proxy slot is set.

### Checks

- Header facts: this address alone, at block 26,438,999; 7 addresses run this code.
- Ruled out: a fixed gas amount for the recovery: the call to address 1 passes all remaining gas (GAS before CALL at 0x0b1a), so nothing breaks with nobody migrating.
- Ruled out: an ERC-1271 or code-size branch for a signer with code: the signature check only recovers and compares (0x0980-0x09ef).
- Ruled out: a direct path: the caller does not count as a signer (the recovered address must differ from the caller), and no other function sends ETH out; flushForwarderTokens only moves forwarder tokens to this wallet.
- Ruled out: key-state: the three signers have no code at the block (empty code, nonce 0, never sent a transaction, so presumed live).
- Ruled out: an implementation used only by proxies: the address holds its own signers and 1,000 ETH, and its sequence ids show it has sent transfers.
- Ruled out: a replay: the dossier lists none for this code family.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-08: reviewed again and rewritten from checks that were re-run.
