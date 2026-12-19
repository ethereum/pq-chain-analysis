---
id: contract-b8cb3a53-signed-shortcut-lost
format: 2
title: Relay stops accepting signed calls from accounts that take real code
status: candidate
severity: INFORMATIONAL
justification: Only the relayed path stops for signers with real code; nothing is held for them and they can still
  call directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb8cb3a53dbe2147f8d2be89af6932757163d0726'
  label: 'deployed by Rockside: Relayer 2'
  code: bytecode
  code_url: https://etherscan.io/address/0xb8cb3a53dbe2147f8d2be89af6932757163d0726#code
  proxy_of: '0xff571beb8850144f3d0c570dc38c3380cc311edd'
  copies: 8
  family: 1eadfd725e680c5ef88a29ce46739383
  upgradeable: 'yes'
value:
  usd: 2078
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Have signers whose accounts move to real code send their calls directly instead of through this relay.
evidence_level: bytecode
checks:
- id: proxy-slot
  storage: '0xb8cb3a53dbe2147f8d2be89af6932757163d0726'
  slot: '0x0'
  is: '0x000000000000000000000000ff571beb8850144f3d0c570dc38c3380cc311edd'
  says: storage slot 0 of the proxy holds the implementation address
  for:
  - proxy_of
  - upgradeable
  - what
- id: proxy-code
  bytecode: '0xb8cb3a53dbe2147f8d2be89af6932757163d0726'
  has: 600080546040516001600160a01b0390911691369082376000803683855af4
  says: the proxy loads slot 0 and delegate-calls it with the call data
  for:
  - proxy_of
  - what
- id: impl-fn
  call: '0xb8cb3a53dbe2147f8d2be89af6932757163d0726'
  fn: implementation()(address)
  args: []
  is: '0xff571beb8850144f3d0c570dc38c3380cc311edd'
  says: the proxy reports this implementation
  for:
  - proxy_of
- id: upgrade
  bytecode: '0xff571beb8850144f3d0c570dc38c3380cc311edd'
  has: 600080546001600160a01b0383166001600160a01b0319909116811790915560408051918252517f2989b377
  says: upgradeTo writes the new implementation into slot 0 and logs it
  for:
  - upgradeable
- id: owner-gate
  bytecode: '0xff571beb8850144f3d0c570dc38c3380cc311edd'
  has: 29b2b73232b91034b9903737ba1030b71037bbb732b9
  says: owner functions revert with 'Sender is not an owner' for other callers
  for:
  - upgradeable
  - whose
- id: withdraw
  selector: '0xff571beb8850144f3d0c570dc38c3380cc311edd'
  fn: withdraw(uint256)
  says: the code has an owner withdraw function
  for:
  - whose
- id: ecrecover
  bytecode: '0xff571beb8850144f3d0c570dc38c3380cc311edd'
  has: 516001600160a01b03891692600192610102808301939192601f198301929081900390
  says: the code calls the ecrecover precompile (address 1) on the EIP-712 hash with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: compare
  bytecode: '0xff571beb8850144f3d0c570dc38c3380cc311edd'
  has: 602060405103516001600160a01b031614
  says: the recovered address is compared for equality with the signer passed in
  for:
  - action
  - evidence-1
  - justification
  - what
- id: sig-string
  bytecode: '0xff571beb8850144f3d0c570dc38c3380cc311edd'
  has: 14da59db995c881a5cc81b9bdd081d985b1a59
  says: a failed comparison reverts with 'Signature is not valid'
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xff571beb8850144f3d0c570dc38c3380cc311edd'
  has: 1626ba7e
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - what
- id: no-1271-legacy
  bytecode: '0xff571beb8850144f3d0c570dc38c3380cc311edd'
  has: 20c13b0b
  absent: true
  says: the code never asks a signer through the legacy ERC-1271 selector
  for:
  - what
- id: refund
  bytecode: '0xff571beb8850144f3d0c570dc38c3380cc311edd'
  has: 436f756c64206e6f7420726566756e642067617320746f2072656c61796572
  says: the relay refunds the relayer's gas from the contract's ETH ('Could not refund gas to relayer')
  for:
  - what
  - whose
- id: relayer-gate
  call: '0x3a456db4cf796f5b4b212d189153046823b4aa10'
  fn: verify(address)(bool)
  args:
  - '0xdf4e6318689c2446bad6a813409917b16a94bfd0'
  is: true
  says: the registry the relay asks still whitelists the relayer seen in its use
  for:
  - what
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xb8cb3a53dbe2147f8d2be89af6932757163d0726'
  is: '1151765385500000000'
  says: the relay holds about 1.15 ETH, its gas pool
  for:
  - whose
- id: relay-tx
  tx: '0xe2669cc6d382dfb2911909fe8b633c92e6a05f256868de94d34bd25cbe8fea19'
  to: '0xb8cb3a53dbe2147f8d2be89af6932757163d0726'
  ok: true
  says: a whitelisted relayer submitted a signed call to the Safe proxy factory through this relay
  for:
  - evidence-2
  - what
- id: factory-direct
  call: '0x76e2cfc1f5fa8f6a5b3fc4c8f4788f0116861f9b'
  fn: createProxyWithNonce(address,bytes,uint256)(address)
  args:
  - '0x34cfac646f301356faa8b21e94227e3583fe3f5f'
  - 0x
  - '1'
  from: '0x66a0ff664f8509370c5d718a0f69ac1dc01f5c3d'
  is: '0xe692df6e740e5ac953f073cc2842574a07178007'
  says: the destination seen takes the same factory call sent directly by the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: relayer-then
  nonce: '0xdf4e6318689c2446bad6a813409917b16a94bfd0'
  is: 2165
  at: 20000000
  says: the relayer had sent 2,165 transactions by block 20,000,000
  for:
  - what
- id: relayer-now
  nonce: '0xdf4e6318689c2446bad6a813409917b16a94bfd0'
  is: 2165
  says: the relayer has sent nothing since block 20,000,000
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-b8cb3a53, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-30, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Meta-transaction relay proxy (unverified): each call''s signature is checked against the signer
    named in the call, not a stored key, and the signer can call the destination directly. Moved to signed-shortcut-lost,
    PQ-19 INFORMATIONAL. The 1.15 ETH is the owners'' gas pool. Refuter agreed.'
- who: "reader-30"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: bytecode compare and 'Signature is not valid' checks, the relayed tx input (to 0x76e2 factory, createProxyWithNonce, ProxyCreation log) and the direct factory call settle it"
  claims: "a743856b473cd2b52dd36d11eef668ca4273bee12f131ee66aef8206f8f96d68"
related: []
---

## What happens

This relay forwards a signed call to its destination and pays the relayer's gas from its own ETH. A signer whose account takes real code is refused; an EIP-7702 delegation keeps working. The signer can still send its call directly; the known relayer has been idle for over two years.

## Evidence

- [The relay's code](https://etherscan.io/address/0xff571beb8850144f3d0c570dc38c3380cc311edd#code) compares the recovered address with the signer named in the call and reverts "Signature is not valid".
- [A relayed call](https://etherscan.io/tx/0xe2669cc6d382dfb2911909fe8b633c92e6a05f256868de94d34bd25cbe8fea19) deployed a Safe through the Safe proxy factory, which takes the same call from anyone directly.

## Reviewer notes

### Mechanism

The address is a 203-byte proxy that delegates every call to the address in storage slot 0, 0xff571beb…; implementation() returns it. In the implementation, relay (selector 0x7abaf7c9) first asks the registry in slot 2 (0x3a456db4…, verify(address), selector 0x63a9c3d7) whether msg.sender is a whitelisted relayer, checks an optional destination whitelist (off: slot 4 low byte is 0), builds an EIP-712 hash (0x1901 prefix, domain in slot 5) over the signer, destination, data and nonce, calls precompile 1 with all gas and requires the recovered address to equal the signer argument ("Signature is not valid"), then checks and bumps the signer's nonce, calls the destination with the data followed by the signer address, and refunds the relayer's gas from the contract's ETH ("Could not refund gas to relayer"). A second entry (0xd1159318) does the same but only when called by the contract itself. Owners (mapping in slot 1, "Sender is not an owner") can withdraw the ETH, replace the registry, set the destination whitelist and call upgradeTo, which writes slot 0. The only signer seen in 10,040 relayed calls up to block 12,899,967, 0x66a0ff66…, is an EOA and an owner here; any signer can use the path.

### Checks

- Header facts: this address alone, at block 26,438,999; 8 addresses run this code.
- Ruled out: a stored signer to rotate (the row's claim): the recovered address is compared with the signer named in the call, never with stored state; the replaceable relayer list is a msg.sender check through the registry, not a signature.
- Ruled out: an ERC-1271 path for a signer with code: neither 0x1626ba7e nor 0x20c13b0b appears in the implementation's code.
- Ruled out: a break with nobody migrating: the recovery gets all remaining gas (GAS before STATICCALL), and the dossier lists no replay.
- Ruled out: a lock: the contract holds only the gas pool it refunds relayers from, which owners withdraw by a direct call; it holds nothing for signers.
- Ruled out: a closed path: the contract is initialized and the registry still reports the known relayer 0xdf4e6318… as whitelisted, so a relayer could use it again.
- Ruled out: other copies: the study's family counts 8 addresses with this code; the dossier names none, and this card covers this address only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
