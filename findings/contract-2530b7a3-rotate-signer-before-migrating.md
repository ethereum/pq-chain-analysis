---
id: contract-2530b7a3-rotate-signer-before-migrating
format: 2
title: The oracle refuses rounds once its reporter account takes real code
status: candidate
severity: INFORMATIONAL
justification: A signed round is checked against a stored reporter key; that key must be rotated before its account
  takes real code.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2530b7a34d070c079ca05a4357dfa48887c76c70'
  code: bytecode
  code_url: https://etherscan.io/address/0x2530b7a34d070c079ca05a4357dfa48887c76c70#code
  proxy_of: '0x0a25a7337fde482830ac9e14028fc50ce8623097'
  copies: 1
  upgradeable: 'yes'
  admin: '0x628c1274bab9cbf1e0423c3aea18aad7bfbf9fa7'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Have the guardian pause the oracle, call setReporter with a new key, then unpause, before the old account
  takes real code.
evidence_level: bytecode
checks:
- id: proxy-code
  code: '0x2530b7a34d070c079ca05a4357dfa48887c76c70'
  is: contract
  bytes: 1460
  says: this address runs 1,460 bytes of its own code, not an empty account
  for:
  - what
- id: impl-slot
  storage: '0x2530b7a34d070c079ca05a4357dfa48887c76c70'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000000a25a7337fde482830ac9e14028fc50ce8623097'
  says: the EIP-1967 implementation slot names 0x0a25a733… as the code this proxy runs
  for:
  - what
- id: impl-code
  code: '0x0a25a7337fde482830ac9e14028fc50ce8623097'
  is: contract
  bytes: 14927
  says: the implementation holds 14,927 bytes of code
  for:
  - notes
- id: impl-unused
  call: '0x0a25a7337fde482830ac9e14028fc50ce8623097'
  fn: reporter()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: 'the implementation''s own reporter is the zero address: nothing is set up there'
  for:
  - evidence-1
- id: impl-slot3
  storage: '0x0a25a7337fde482830ac9e14028fc50ce8623097'
  slot: '0x3'
  is: '0x0'
  says: the implementation's slot 3, where the reporter lives, is zero at its own address
  for:
  - evidence-1
- id: reporter
  call: '0x2530b7a34d070c079ca05a4357dfa48887c76c70'
  fn: reporter()(address)
  is: '0x840128d46e23ccc5786840798a87db42461131e1'
  says: the proxy's stored reporter is 0x840128d4…31e1
  for:
  - evidence-1
  - what
- id: reporter-slot
  storage: '0x2530b7a34d070c079ca05a4357dfa48887c76c70'
  slot: '0x3'
  is: '0x00000000000000000001d300840128d46e23ccc5786840798a87db42461131e1'
  says: slot 3 holds that reporter in its low 20 bytes and the last settled round, 467, above it
  for:
  - evidence-1
  - evidence-3
  - justification
  - what
- id: guardian
  call: '0x2530b7a34d070c079ca05a4357dfa48887c76c70'
  fn: guardian()(address)
  is: '0x545c342b83a9700f2b0615a8569b36856e77b7ac'
  says: the guardian is 0x545c342b…b7ac
  for:
  - action
  - what
- id: guardian-slot
  storage: '0x2530b7a34d070c079ca05a4357dfa48887c76c70'
  slot: '0x1'
  is: '0x00000000000000006add3618545c342b83a9700f2b0615a8569b36856e77b7ac'
  says: slot 1 holds the same guardian and the genesis timestamp
  for:
  - notes
- id: paused
  call: '0x2530b7a34d070c079ca05a4357dfa48887c76c70'
  fn: paused()(bool)
  is: false
  says: the contract is not paused at the block
  for:
  - action
  - what
- id: reporter-eoa
  code: '0x840128d46e23ccc5786840798a87db42461131e1'
  is: empty
  says: the reporter's account holds no code today
  for:
  - justification
  - what
- id: reporter-nonce
  nonce: '0x840128d46e23ccc5786840798a87db42461131e1'
  is: 0
  says: 'the reporter''s account has never sent a transaction: it signs off chain'
  for:
  - notes
- id: guardian-eoa
  code: '0x545c342b83a9700f2b0615a8569b36856e77b7ac'
  is: empty
  says: the guardian is a plain account with no code
  for:
  - action
  - what
- id: set-sel
  selector: '0x0a25a7337fde482830ac9e14028fc50ce8623097'
  fn: setReporter(address)
  says: the code has setReporter(address), selector 0x4c925032
  for:
  - action
  - justification
  - what
- id: submit-sel
  selector: '0x0a25a7337fde482830ac9e14028fc50ce8623097'
  fn: submitRounds((uint64,uint64,bytes32)[],uint64,uint256,uint256,bytes)
  says: the code has submitRounds taking rounds, a round, a nonce, a deadline and a signature
  for:
  - what
- id: slot3-signer
  bytecode: '0x0a25a7337fde482830ac9e14028fc50ce8623097'
  has: 600354909150611a949073ffffffffffffffffffffffffffffffffffffffff168287876123b156
  says: submitRounds loads slot 3, masks it to an address and hands it to the signature checker
  for:
  - justification
  - what
- id: ecrecover
  bytecode: '0x0a25a7337fde482830ac9e14028fc50ce8623097'
  has: 60019060a0016020604051602081039080840390855afa
  says: the checker recovers the signature through the ecrecover precompile, giving it all the gas
  for:
  - what
- id: erc1271
  bytecode: '0x0a25a7337fde482830ac9e14028fc50ce8623097'
  has: 1626ba7e
  says: a signer that fails recovery is asked through ERC-1271 isValidSignature
  for:
  - action
  - what
- id: invalid-sig
  bytecode: '0x0a25a7337fde482830ac9e14028fc50ce8623097'
  has: c27d68ba
  says: a submission whose signature does not match reverts with InvalidReporterSignature
  for:
  - what
- id: set-guard
  bytecode: '0x0a25a7337fde482830ac9e14028fc50ce8623097'
  has: 5b60015473ffffffffffffffffffffffffffffffffffffffff1633146109de
  says: setReporter compares the caller with the address in slot 1 before it writes
  for:
  - action
  - what
- id: set-write
  bytecode: '0x0a25a7337fde482830ac9e14028fc50ce8623097'
  has: 600380547fffffffffffffffffffffffff000000000000000000000000000000000000000081169093179055
  says: setReporter writes the new address into slot 3's low 20 bytes
  for:
  - action
- id: tx
  tx: '0x37ae4d13d67e0b2e9aaf95bd159038f2b45567c84a6d311ff427e2359a4f2fd4'
  to: '0x2530b7a34d070c079ca05a4357dfa48887c76c70'
  ok: true
  says: a real submitRounds transaction to this proxy succeeded
  for:
  - evidence-2
  - what
- id: relay-ok
  call: '0x2530b7a34d070c079ca05a4357dfa48887c76c70'
  data: '0xa653e51e00000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000001d30000000000000000000000000000000000000000000000000000000000000073000000000000000000000000000000000000000000000000000000006ae185030000000000000000000000000000000000000000000000000000000000000120000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000001ae0000000000000000000000000000000000000000000000000000000000000118ffd9b34bdc618ca8754b9b2e091fa359bb679829bd30ec174438830d588e49c60000000000000000000000000000000000000000000000000000000000000041ab2fbc942c8ac7cf9c0f786d780c1042f3bf6822bef1511f0f0ec28b7aeabe3871c689fce510f5a4c36d0db34e96020f483fb8ca83e2347329cd08aa73373a241c00000000000000000000000000000000000000000000000000000000000000'
  at: 26288921
  is: 0x
  says: that signed submission succeeds against the state just before its transaction
  for:
  - evidence-2
  - what
- id: relay-other
  call: '0x2530b7a34d070c079ca05a4357dfa48887c76c70'
  data: '0xa653e51e00000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000001d30000000000000000000000000000000000000000000000000000000000000073000000000000000000000000000000000000000000000000000000006ae185030000000000000000000000000000000000000000000000000000000000000120000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000001ae0000000000000000000000000000000000000000000000000000000000000118ffd9b34bdc618ca8754b9b2e091fa359bb679829bd30ec174438830d588e49c60000000000000000000000000000000000000000000000000000000000000041ab2fbc942c8ac7cf9c0f786d780c1042f3bf6822bef1511f0f0ec28b7aeabe3871c689fce510f5a4c36d0db34e96020f483fb8ca83e2347329cd08aa73373a241c00000000000000000000000000000000000000000000000000000000000000'
  at: 26288921
  override:
    '0x2530b7a34d070c079ca05a4357dfa48887c76c70':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000003': '0x00000000000000000001ad000000000000000000000000000000000000000001'
  reverts_with: '0xc27d68ba'
  says: the same submission is rejected once slot 3 names another signer
  for:
  - evidence-2
  - what
- id: new-round
  call: '0x2530b7a34d070c079ca05a4357dfa48887c76c70'
  data: '0xa653e51e00000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000001d4000000000000000000000000000000000000000000000000000000000000007400000000000000000000000000000000000000000000000000000000700000000000000000000000000000000000000000000000000000000000000000000120000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000001ae0000000000000000000000000000000000000000000000000000000000000118ffd9b34bdc618ca8754b9b2e091fa359bb679829bd30ec174438830d588e49c60000000000000000000000000000000000000000000000000000000000000041ab2fbc942c8ac7cf9c0f786d780c1042f3bf6822bef1511f0f0ec28b7aeabe3871c689fce510f5a4c36d0db34e96020f483fb8ca83e2347329cd08aa73373a241c00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: '0xc27d68ba'
  says: at the block a round for round 468, nonce 116 and a future deadline reaches the signature check
  for:
  - evidence-2
- id: relay-1271
  call: '0x2530b7a34d070c079ca05a4357dfa48887c76c70'
  data: '0xa653e51e00000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000001d30000000000000000000000000000000000000000000000000000000000000073000000000000000000000000000000000000000000000000000000006ae185030000000000000000000000000000000000000000000000000000000000000120000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000001ae0000000000000000000000000000000000000000000000000000000000000118ffd9b34bdc618ca8754b9b2e091fa359bb679829bd30ec174438830d588e49c60000000000000000000000000000000000000000000000000000000000000041ab2fbc942c8ac7cf9c0f786d780c1042f3bf6822bef1511f0f0ec28b7aeabe3871c689fce510f5a4c36d0db34e96020f483fb8ca83e2347329cd08aa73373a241c00000000000000000000000000000000000000000000000000000000000000'
  at: 26288921
  override:
    '0x2530b7a34d070c079ca05a4357dfa48887c76c70':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000003': '0x00000000000000000001ad0000000000000000000000000000000000000000aa'
    '0x00000000000000000000000000000000000000aa':
      code: '0x7f1626ba7e000000000000000000000000000000000000000000000000000000005f5260205ff3'
  is: 0x
  says: the same submission is accepted when slot 3 names a contract that answers ERC-1271 with the magic value
  for:
  - action
  - what
- id: settled-467
  call: '0x2530b7a34d070c079ca05a4357dfa48887c76c70'
  data: '0xa653e51e00000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000001d3000000000000000000000000000000000000000000000000000000000000007400000000000000000000000000000000000000000000000000000000700000000000000000000000000000000000000000000000000000000000000000000120000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000001ae0000000000000000000000000000000000000000000000000000000000000118ffd9b34bdc618ca8754b9b2e091fa359bb679829bd30ec174438830d588e49c60000000000000000000000000000000000000000000000000000000000000041ab2fbc942c8ac7cf9c0f786d780c1042f3bf6822bef1511f0f0ec28b7aeabe3871c689fce510f5a4c36d0db34e96020f483fb8ca83e2347329cd08aa73373a241c00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: '0x0e0914f1'
  says: round 467, the round slot 3 names, is already settled and refused before the signature
  for:
  - evidence-3
- id: current-round
  call: '0x2530b7a34d070c079ca05a4357dfa48887c76c70'
  fn: currentRound()(uint64)
  is: 3479
  says: the current round at the block is 3,479
  for:
  - evidence-3
- id: round-duration
  call: '0x2530b7a34d070c079ca05a4357dfa48887c76c70'
  fn: ROUND_DURATION()(uint256)
  is: 600
  says: a round lasts 600 seconds
  for:
  - evidence-3
- id: delegation
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: the pinned text still recovers an account that holds an EIP-7702 delegation
  for:
  - what
- id: set-needs-pause
  call: '0x2530b7a34d070c079ca05a4357dfa48887c76c70'
  fn: setReporter(address)
  args:
  - '0x1111111111111111111111111111111111111111'
  from: '0x545c342b83a9700f2b0615a8569b36856e77b7ac'
  reverts_with: '0x8dfc202b'
  says: setReporter reverts until the oracle is paused
  for:
  - action
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-2530b7a3-2, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-63, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: author a-2530b7a3 + two refuters agree: unverified proxy, reporter key codeless, pause then setReporter
    then unpause; the same address''s PQ-18 failure got a row of its own'
- who: "reader-63"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds at block 26,438,999: the proxy runs the oracle, the stored reporter has no code, the real submission passes and the same call reverts when slot 3 names another key, an ERC-1271 account passes, and the guardian can pause, setReporter and unpause."
  claims: "f2086225d5dd7873714ce81d74a981a7cf5aac53353cb83619d36918660a552a"
related: []
---

## What happens

The proxy is an oracle: a round's signature is checked on chain against the stored reporter key. If that account takes real code the check fails, unless the new code answers ERC-1271, and rounds stop until the key is replaced. An EIP-7702 delegation still signs.

## Evidence

- The proxy answers reporter() with 0x840128d4…31e1, the address in its own slot 3, and the implementation holds no reporter of its own. ([its code](https://etherscan.io/address/0x2530b7a34d070c079ca05a4357dfa48887c76c70#code))
- A round relayed to this proxy succeeds with the reporter's signature, and the same calldata reverts with InvalidReporterSignature once slot 3 names another address. ([the transaction](https://etherscan.io/tx/0x37ae4d13d67e0b2e9aaf95bd159038f2b45567c84a6d311ff427e2359a4f2fd4))
- Round 467 is settled while round 3,479 is current, so no round has been accepted for about three weeks. ([its code](https://etherscan.io/address/0x2530b7a34d070c079ca05a4357dfa48887c76c70#code))

## Reviewer notes

### Mechanism

The proxy (EIP-1967, implementation 0x0a25a733…, admin 0x628c1274…) delegatecalls the oracle code. submitRounds (0xa653e51e) checks the pause flag, the batch size (16 at most), the settled round (slot 3 shifted right 168 bits must be below the submitted round), the round window, the authorization deadline and the nonce (slot 5), hashes the rounds with ROUND_TYPEHASH 0x616babeb… and calls the signature checker with the address in slot 3's low 20 bytes (0x1a6d-0x1a93). The checker is Solady's: ECDSA.tryRecover builds (hash, v, r, s) and STATICCALLs the precompile at 0x01 with all gas (0x2e4a-0x2e60), then compares the recovered address with the signer (0x240d-0x2443); on a mismatch it asks the signer through ERC-1271 isValidSignature (0x1626ba7e, 0x2cd6); both false reverts with InvalidReporterSignature (0xc27d68ba). setReporter (0x4c925032) requires msg.sender to be the guardian in slot 1, rejects zero, the current reporter and the contract itself, then writes the address into slot 3's low 20 bytes and resets the nonce.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: the implementation as a second copy in use: it answers reporter() with the zero address and its slot 3 is zero, so no state is set up there; the study's runs table names one proxy and no other runner of its code.
- Ruled out: a second writer of the round data: none. Outside the internal helpers the code writes only the paused byte (pause, unpause), slot 3's address (setReporter) and slot 3's round with slot 5's nonce and the round data (submitRounds).
- Ruled out: a direct path that skips the signature: submitRounds is the only function that writes a round, and it always calls the checker.
- Ruled out: an ERC-1271 fallback that keeps a migrated reporter working: present, so the card says 'unless the new code answers ERC-1271' and does not claim that every migration stops the oracle.
- Ruled out: the key already rotated or unset: no. reporter() is 0x840128d4…31e1 at the block and that account holds no code.
- Ruled out: the path closed by a pause: no. paused() is false at the block.
- Ruled out: a replay of the real transaction under the change: the dossier carries no replay for this code, so the card rests on the code, the state and the calls, and stays a candidate.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
