---
id: contract-c917434e-signed-shortcut-lost
format: 2
title: Wallet key or cosigner with real code must send, not sign, its approvals
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the key or the cosigner moves to real code; that account still approves by sending
  the call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc917434e55463a8ed222c20a90be82841cdf9143'
  code: bytecode
  code_url: https://etherscan.io/address/0xc917434e55463a8ed222c20a90be82841cdf9143#code
  proxy_of: '0xcbc2d66110784f7131b7ff583838f12ab96bab4c'
  copies: 2
  family: 1bb17fc85a3ad6ec48ff5437880ea6ed
  upgradeable: 'no'
value:
  usd: 68
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Before moving both the key and the cosigner to real code, replace one of them with a plain key through setAuthorized.
evidence_level: bytecode
checks:
- id: sel-signer-sends
  selector: '0xcbc2d66110784f7131b7ff583838f12ab96bab4c'
  fn: invoke1SignerSends(uint8,bytes32,bytes32,bytes)
  says: the wallet code has invoke1SignerSends
  for:
  - evidence-1
- id: sel-cosigner-sends
  selector: '0xcbc2d66110784f7131b7ff583838f12ab96bab4c'
  fn: invoke1CosignerSends(uint8,bytes32,bytes32,uint256,bytes)
  says: the wallet code has invoke1CosignerSends
  for:
  - evidence-1
- id: signer-sends
  bytecode: '0xcbc2d66110784f7131b7ff583838f12ab96bab4c'
  has: 600080543301815260016020526040902054600160a060020a0381811690831614806113685750600160a060020a0381163314
  says: invoke1SignerSends requires the cosigner stored for the sender to be the recovered address or the sender
  for:
  - action
  - evidence-1
  - justification
  - what
- id: cosigner-sends
  bytecode: '0xcbc2d66110784f7131b7ff583838f12ab96bab4c'
  has: 60008054600160a060020a0380841691820183526001602052604090922054918216148061192b5750600160a060020a0381163314
  says: invoke1CosignerSends requires the cosigner stored for the recovered key to be that key or the sender
  for:
  - action
  - evidence-1
  - justification
  - what
- id: own-cosigner
  bytecode: '0xcbc2d66110784f7131b7ff583838f12ab96bab4c'
  has: 600080543390810182526001602052604090912054600160a060020a031614
  says: invoke0 runs only for a sender that is its own cosigner
  for:
  - what
- id: only-invoked
  bytecode: '0xcbc2d66110784f7131b7ff583838f12ab96bab4c'
  has: 5b333014611ac057
  says: setAuthorized runs only when the wallet calls itself
  for:
  - action
- id: set-auth
  bytecode: '0xcbc2d66110784f7131b7ff583838f12ab96bab4c'
  has: 5b60008054600160a060020a038416908101825260016020908152604092839020849055
  says: setAuthorized writes the cosigner for an address under the current authVersion
  for:
  - action
- id: recovery-guard
  bytecode: '0xcbc2d66110784f7131b7ff583838f12ab96bab4c'
  has: 5b600354600160a060020a03163314611482
  says: emergencyRecovery requires the sender to be the recovery address in slot 3
  for:
  - notes
- id: auth-version
  call: '0xc917434e55463a8ed222c20a90be82841cdf9143'
  fn: authVersion()(uint256)
  args: []
  is: '1461501637330902918203684832716283019655932542976'
  says: the wallet's authVersion is 2^160
  for:
  - evidence-2
- id: auth
  call: '0xc917434e55463a8ed222c20a90be82841cdf9143'
  fn: authorizations(uint256)(address)
  args:
  - '2075857370038967715961621304363323490888738655035'
  is: '0x15ec3bf4eddd782002098afbc811d69f3158900a'
  says: key 0x6b9ca9f0 is authorized with cosigner 0x15ec3bf4 at the block
  for:
  - evidence-2
  - what
  - whose
- id: authorized-log
  logs: '0xc917434e55463a8ed222c20a90be82841cdf9143'
  topic: '0xb39b5f240c7440b58c1c6cfd328b09ff9aa18b3c8ef4b829774e4f5bad039416'
  from: 6791454
  to: 6791454
  count: 1
  says: the creation block holds one Authorized event of this wallet
  for:
  - evidence-2
  - what
- id: recovery
  call: '0xc917434e55463a8ed222c20a90be82841cdf9143'
  fn: recoveryAddress()(address)
  args: []
  is: '0xcbf4358aa9412eec5883286ebd556944e7bb9867'
  says: the recovery address
  for:
  - notes
- id: key-code
  code: '0x6b9ca9f0fbea46ecf0efd71262ae576fc523cb3b'
  is: empty
  says: the key is a plain account
  for:
  - evidence-2
- id: cosigner-code
  code: '0x15ec3bf4eddd782002098afbc811d69f3158900a'
  is: empty
  says: the cosigner is a plain account
  for:
  - evidence-2
- id: recovery-code
  code: '0xcbf4358aa9412eec5883286ebd556944e7bb9867'
  is: empty
  says: the recovery address is a plain account
  for:
  - notes
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xc917434e55463a8ed222c20a90be82841cdf9143'
  is: '37689384737861407'
  says: the wallet holds its owner's ETH
  for:
  - whose
- id: no-1271
  selector: '0xcbc2d66110784f7131b7ff583838f12ab96bab4c'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: no ERC-1271 check
  for:
  - notes
- id: full-gas
  bytecode: '0xcbc2d66110784f7131b7ff583838f12ab96bab4c'
  has: 50505060206040516020810390808403906000865af1
  says: the recovery call forwards all gas
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-c917434e, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-42, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Unverified two-party wallet (an EIP-1167 clone of 0xcbc2d661, Dapper-style invoke paths): one key
    0x6b9ca9f0 with cosigner 0x15ec3bf4, both plain accounts, read from authorizations() at the block and the single
    Authorized event of its creation block. Each party can send a call that carries the other''s ECDSA signature,
    so a party whose account takes real code loses only its signature and still approves by sending. Moved from
    rotate-signer-before-migrating to signed-shortcut-lost, INFORMATIONAL PQ-19 (was LOW), candidate on bytecode
    evidence. Fix: before both move to code, replace one with a plain key through setAuthorized. The reader answered
    the earlier author''s log question from one log read at the creation block; no corrections to the draft; refuter
    agreed.'
- who: "reader-42"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: invoke1SignerSends/invoke1CosignerSends checks and authorizations[2^160+key]=cosigner at the block show either party keeps a direct send when its signature is lost"
  claims: "65bb13591d7a764e8514428e54ea989086ce271046845b6d79e12cd941ea575a"
related: []
---

## What happens

This wallet runs a call when its one key and that key's cosigner both approve: one sends it, the other signs it with ECDSA. An account that moves to real code loses its signature here and still approves by sending; an EIP-7702 delegation keeps working.

## Evidence

- The [wallet code](https://etherscan.io/address/0xcbc2d66110784f7131b7ff583838f12ab96bab4c#code) accepts a call from the key with the cosigner's signature, or from the cosigner with the key's.
- Its [creation](https://etherscan.io/tx/0x29a0f75b10345134a18d3aae1682b9f55ef21c800b6ffa6f84f2cac9731270f5) set the key and cosigner; both are still in place and plain accounts.

## Reviewer notes

### Mechanism

Clone of unverified code 0xcbc2d661. invoke1SignerSends (0x57e61e29) recovers an ECDSA signature and requires authorizations[authVersion + msg.sender] to equal the recovered address or msg.sender. invoke1CosignerSends (0x9ada56c4) recovers the key's signature and requires authorizations[authVersion + recovered] to equal it or msg.sender, so the cosigner sends. invoke2 (0x073d6eff) recovers both. invoke0 needs the key to be its own cosigner, which it is not here. At the block authVersion is 2^160 and authorizations[2^160 + key 0x6b9ca9f0] is cosigner 0x15ec3bf4, set by the one Authorized event at creation. setAuthorized (0xbf4fb0c0) only runs from the wallet itself (msg.sender == address(this)) and writes authorizations[authVersion + address] = cosigner. emergencyRecovery (0x727b7acf) needs no signature: msg.sender must equal storage slot 3, the recovery address 0xcbf4358a, and it bumps authVersion and installs a new key and cosigner. If both key and cosigner take real code, no invoke path recovers a valid signature, and only emergencyRecovery or a rotation done before restores use. The key's wallet nonce is 0 at the block. All recoveries forward all gas.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: a fixed gas amount for the recovery: each call to the precompile forwards GAS (bytecode 6000865af1), so nothing breaks with nobody migrating.
- Ruled out: an ERC-1271 path for a signer with code: neither isValidSignature selector (0x1626ba7e, 0x20c13b0b) is in the code.
- Ruled out: a lock when one party migrates: the key still sends invoke1SignerSends and the cosigner still sends invoke1CosignerSends, so the act stays open by a direct call; this is why the row moves from a rotate notice to a signed-shortcut notice.
- Ruled out: a lock even when both migrate: the recovery address 0xcbf4358a (no code, nonce 4) can call emergencyRecovery without any signature.
- Ruled out: a second key: the only Authorized event at creation names key 0x6b9ca9f0; later keys are not excluded, since no wide log read was made, and the card names none.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
