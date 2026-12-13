---
id: ecdsasigner-6a6f069e-rotate-signer-before-migrating
format: 2
title: Wallets must replace this module's ECDSA key before it moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a key holder moves its account to real code; the wallet can replace the key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6a6f069e2a08c2468e7724ab3250cdbfba14d4ff'
  name: ECDSASigner
  label: 'deployed by Stackup: Bundler 2'
  code: verified
  code_url: https://etherscan.io/address/0x6a6f069e2a08c2468e7724ab3250cdbfba14d4ff#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 3215
impact: liveness
action: Tell wallet users to reinstall the permission with a new key before moving the old key's account to real
  code.
evidence_level: source
checks:
- id: stored
  source: '0x6a6f069e2a08c2468e7724ab3250cdbfba14d4ff'
  file: src/ECDSASigner.sol
  line: 20
  has: address owner = signer[id][msg.sender];
  says: the key is the one the calling wallet stored for the permission
  for:
  - evidence-1
  - what
  - whose
- id: recover
  source: '0x6a6f069e2a08c2468e7724ab3250cdbfba14d4ff'
  file: src/ECDSASigner.sol
  line: 22
  has: if (owner == ECDSA.recover(userOpHash, sig)) {
  says: the operation's signature is recovered with ECDSA and compared with the stored key
  for:
  - evidence-1
  - justification
  - what
- id: recover1271
  source: '0x6a6f069e2a08c2468e7724ab3250cdbfba14d4ff'
  file: src/ECDSASigner.sol
  line: 40
  has: if (owner == ECDSA.recover(hash, sig)) {
  says: message signatures are also checked only by ECDSA recovery
  for:
  - what
- id: install
  source: '0x6a6f069e2a08c2468e7724ab3250cdbfba14d4ff'
  file: src/ECDSASigner.sol
  lines:
  - 51
  - 55
  has: signer[id][msg.sender] = address(bytes20(_data[0:20]));
  says: installing the permission writes the calling wallet's key
  for:
  - action
  - evidence-2
  - justification
- id: uninstall
  source: '0x6a6f069e2a08c2468e7724ab3250cdbfba14d4ff'
  file: src/ECDSASigner.sol
  lines:
  - 57
  - 61
  has: delete signer[id][msg.sender];
  says: uninstalling deletes the calling wallet's key
  for:
  - action
  - evidence-2
  - justification
- id: key
  call: '0x6a6f069e2a08c2468e7724ab3250cdbfba14d4ff'
  fn: signer(bytes32,address)(address)
  args:
  - '0x07ce348400000000000000000000000000000000000000000000000000000000'
  - '0x687bcec7e7e9dc353b3723172b2df71a7b420101'
  is: '0xa53835d3eb7a8a6666c4771c29bc4db546137b56'
  says: a wallet in use stores this key for a permission
  for:
  - evidence-3
- id: keycode
  code: '0xa53835d3eb7a8a6666c4771c29bc4db546137b56'
  is: empty
  says: the stored key's account has no code
  for:
  - evidence-3
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-6a6f069e, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-56, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: 0x6a6f069e is a Kernel-style ECDSASigner permission module: each wallet stores its own ECDSA
    key here and both signature paths use only Solady ECDSA.recover, with no ERC-1271 path, so a key whose account
    takes real code stops counting; the wallet swaps it by reinstalling the permission. Replays pass under EIP-8151
    alone and with a 7702 delegation. PQ-17, INFORMATIONAL (re-rated from LOW). Refuter agrees; no corrections.'
- who: "reader-56"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, cmd:python3 -I /home/user/glm-reader glm-5.3-flash-uncensored {prompt} {folder}: Settled by source: recover compared with stored signer[id][msg.sender] (lines 20-22, 40), no ERC-1271 fallback; wallet rotates key via uninstall/reinstall (51-61); node: stored key code-less."
  claims: "87be62e7c423273509b48d5078cbbc2fe48a2ef2dee9a24ceb81fdd0ca87fc1c"
related: []
---

## What happens

This module checks signatures for smart wallets: each wallet stores one ECDSA key per permission, and an operation passes only if its signature recovers to that key. If the key's account moves to real code, that permission stops working; an EIP-7702 delegation keeps working.

## Evidence

- [checkUserOpSignature](https://etherscan.io/address/0x6a6f069e2a08c2468e7724ab3250cdbfba14d4ff#code) recovers the signature with ECDSA and compares it with the key the wallet stored.
- A wallet replaces its key by [uninstalling and reinstalling](https://etherscan.io/address/0x6a6f069e2a08c2468e7724ab3250cdbfba14d4ff#code) the permission; each wallet changes only its own entry.
- One wallet in use holds key [0xa538…7b56](https://etherscan.io/address/0xa53835d3eb7a8a6666c4771c29bc4db546137b56), an account without code.

## Reviewer notes

### Mechanism

checkUserOpSignature (lines 14-31) reads signer[id][msg.sender], the key the calling wallet stored for permission id, recovers the user operation hash with ECDSA (raw, then as an eth-signed message) and returns 0 only on a match. checkSignature (lines 33-49) does the same for ERC-1271 requests to the wallet. onInstall writes the key (line 54) only when the entry is empty; onUninstall deletes it (line 59); both key the entry by msg.sender, so a wallet replaces its own key by uninstalling and reinstalling the permission. Wallet 0x687bcec7...0101 (an EIP-1967 proxy) stores key 0xa538...7b56 for id 0x07ce3484, recovered 230 times in the study's two-week window.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for a key with code: none in checkUserOpSignature or checkSignature (lines 14-49).
- Ruled out: a failure with nobody migrating: the study's replay of 0x2918cdd3... succeeds under EIP-8151 alone; it is not cited for the code-at-signer run because its recorded signer differs from the stored key read here.
- Ruled out: proxy or copies: the address is not a proxy and no other address runs this code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
