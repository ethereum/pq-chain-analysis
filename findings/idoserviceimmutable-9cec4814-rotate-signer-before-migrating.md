---
id: idoserviceimmutable-9cec4814-rotate-signer-before-migrating
format: 2
title: IDO sale refuses new phases if its verifier key moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the verifier moves to real code; the registry owner can replace it first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9cec48145df20cf2d65e6d50b7e5a1df75b4b826'
  name: IDOServiceImmutable
  code: verified
  code_url: https://etherscan.io/address/0x9074664f323f6d83d86ebdae391c532ac48bf703#code
  proxy_of: '0x9074664f323f6d83d86ebdae391c532ac48bf703'
  copies: 1
  upgradeable: 'no'
  admin: '0x98e1e4c730da56d95ecf716da4633d056c379211'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the verifier with the registry's setVerifier before the verifier key's account takes real code.
evidence_level: source
checks:
- id: sigver
  source: '0x9074664f323f6d83d86ebdae391c532ac48bf703'
  file: src/IDO/services/IDO.service.sol
  lines:
  - 584
  - 590
  has: signer == IRegistry(registry).getVerifier()
  says: the recovered signer must equal the verifier the registry returns
  for:
  - evidence-1
  - justification
  - what
- id: ecdsa65
  source: '0x9074664f323f6d83d86ebdae391c532ac48bf703'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 57
  has: if (signature.length == 65) {
  says: the ECDSA recover used accepts only a 65-byte signature
  for:
  - evidence-1
  - what
- id: modify
  source: '0x9074664f323f6d83d86ebdae391c532ac48bf703'
  file: src/IDO/services/IDO.service.sol
  lines:
  - 546
  - 550
  has: _signatureVerification(hashedMessage, _signature);
  says: setting or updating a phase needs the verifier's signature over its config
  for:
  - what
- id: whitelist
  source: '0x9074664f323f6d83d86ebdae391c532ac48bf703'
  file: src/IDO/services/IDO.service.sol
  lines:
  - 251
  - 261
  has: _signatureVerification(message, _signature);
  says: a whitelist buy needs the verifier's signature on the buyer's allocation
  for:
  - what
- id: registry
  call: '0x9cec48145df20cf2d65e6d50b7e5a1df75b4b826'
  fn: registry()(address)
  is: '0xbf6abdac184653cf01f64f1c46f22482f8e717ea'
  says: the registry this sale asks for its verifier
  for:
  - what
- id: verifier
  call: '0xbf6abdac184653cf01f64f1c46f22482f8e717ea'
  fn: getVerifier()(address)
  is: '0x8d4d503142cfee0a76dedf4f629fbc0e29b882a1'
  says: the verifier key the registry returns at the block
  for:
  - what
- id: verifier-code
  code: '0x8d4d503142cfee0a76dedf4f629fbc0e29b882a1'
  is: empty
  says: the verifier account has no code at the block, so it signs today
  for:
  - notes
- id: setv-src
  source: '0x3f817022740e53767cdc6dd72134b27a21d9055b'
  file: src/common/Registry.sol
  lines:
  - 118
  - 119
  has: function setVerifier(address _verifier) public onlyOwner {
  says: the registry's owner sets the verifier with setVerifier
  for:
  - action
  - evidence-2
  - justification
- id: reg-owner
  call: '0xbf6abdac184653cf01f64f1c46f22482f8e717ea'
  fn: owner()(address)
  is: '0x98e1e4c730da56d95ecf716da4633d056c379211'
  says: the registry's owner at the block
  for:
  - action
  - evidence-2
- id: setv-owner
  call: '0xbf6abdac184653cf01f64f1c46f22482f8e717ea'
  data: '0x5437988d000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x98e1e4c730da56d95ecf716da4633d056c379211'
  is: 0x
  says: the registry owner's call to setVerifier succeeds
  for:
  - action
  - evidence-2
  - justification
- id: setv-other
  call: '0xbf6abdac184653cf01f64f1c46f22482f8e717ea'
  data: '0x5437988d000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x8d4d503142cfee0a76dedf4f629fbc0e29b882a1'
  reverts: true
  says: the same setVerifier call from the verifier itself reverts
  for:
  - evidence-2
- id: owner
  call: '0x9cec48145df20cf2d65e6d50b7e5a1df75b4b826'
  fn: owner()(address)
  is: '0x98e1e4c730da56d95ecf716da4633d056c379211'
  says: the sale's owner, the same account as the registry's owner
  for:
  - evidence-3
  - what
- id: owner-live
  nonce: '0x98e1e4c730da56d95ecf716da4633d056c379211'
  min: 105
  says: the owner account has sent transactions, so its key is live
  for:
  - notes
- id: setphase-badsig
  call: '0x9cec48145df20cf2d65e6d50b7e5a1df75b4b826'
  data: '0x65203f5700000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000415826bc30121be95d0d79af604905e83bcb79bb5be10e7a10143fe4d4f237cb101d7fd393d621712d3e1653b8c2383fdc30a06e1f01b0841cd183b91951aac99f1c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x98e1e4c730da56d95ecf716da4633d056c379211'
  reverts_with: Invalid signature
  says: the owner cannot add a phase with a signature from another key
  for:
  - evidence-3
  - what
- id: end
  call: '0x9cec48145df20cf2d65e6d50b7e5a1df75b4b826'
  fn: end()(uint64)
  is: 1716051600
  says: the sale's last phase ends at 1716051600, on 2024-05-18
  for:
  - what
- id: now
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getCurrentBlockTimestamp()(uint256)
  is: 1794969479
  says: the block's timestamp is after the sale's end
  for:
  - what
- id: no-pending
  call: '0x9cec48145df20cf2d65e6d50b7e5a1df75b4b826'
  fn: kickoffPhase()(uint32)
  is: 5
  says: all five phases were kicked off; none is waiting
  for:
  - what
- id: update-closed
  call: '0x9cec48145df20cf2d65e6d50b7e5a1df75b4b826'
  data: '0xc5f262ec00000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x98e1e4c730da56d95ecf716da4633d056c379211'
  reverts_with: Already started
  says: the owner cannot update the last phase, which already started
  for:
  - what
- id: invest-cap
  call: '0x9cec48145df20cf2d65e6d50b7e5a1df75b4b826'
  data: '0x76e886800000000000000000000000000000000000000000000000000000000000000004000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec700000000000000000000000000000000000000000000000000000000006cfdc900000000000000000000000000000000000000000000000000000000006cfdc900000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000415826bc30121be95d0d79af604905e83bcb79bb5be10e7a10143fe4d4f237cb101d7fd393d621712d3e1653b8c2383fdc30a06e1f01b0841cd183b91951aac99f1c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: Exceeds max
  says: a buy of the phase's minimum amount reverts on the sale's total cap
  for:
  - evidence-3
  - what
- id: kickoff-owner
  call: '0x9cec48145df20cf2d65e6d50b7e5a1df75b4b826'
  data: '0x1491936400000000000000000000000000000000000000000000000000000003537eb36c'
  from: '0x98e1e4c730da56d95ecf716da4633d056c379211'
  is: 0x
  says: the owner's kickoff raising the total cap succeeds
  for:
  - evidence-3
  - what
- id: kickoff-other
  call: '0x9cec48145df20cf2d65e6d50b7e5a1df75b4b826'
  data: '0x1491936400000000000000000000000000000000000000000000000000000003537eb36c'
  from: '0x000000000000000000000000000000000000dead'
  reverts: true
  says: another account's kickoff reverts
  for:
  - evidence-3
- id: upgrade
  call: '0x9cec48145df20cf2d65e6d50b7e5a1df75b4b826'
  data: '0x4f1ef286000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000'
  from: '0x98e1e4c730da56d95ecf716da4633d056c379211'
  reverts_with: Not Supported
  says: the owner's attempt to upgrade the sale reverts
  for:
  - upgradeable
- id: setreg
  call: '0x9cec48145df20cf2d65e6d50b7e5a1df75b4b826'
  fn: setRegistry(address)()
  args:
  - '0x000000000000000000000000000000000000dEaD'
  from: '0x98e1e4c730da56d95ecf716da4633d056c379211'
  reverts: true
  says: the owner's attempt to point the sale at another registry reverts
  for:
  - notes
- id: withdraw-call
  source: '0x9074664f323f6d83d86ebdae391c532ac48bf703'
  file: src/IDO/services/IDO.service.sol
  line: 440
  has: 'saleRecipient.call{value: _amount}("");'
  says: withdraw sends ETH with a call that forwards all gas
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x9cec48145df20cf2d65e6d50b7e5a1df75b4b826'
  is: 0
  says: the sale holds no ETH
  for:
  - notes
- id: usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x9cec48145df20cf2d65e6d50b7e5a1df75b4b826'
  is: 0
  says: the sale holds no USDT, a currency its phases accepted
  for:
  - notes
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x9cec48145df20cf2d65e6d50b7e5a1df75b4b826'
  is: 0
  says: the sale holds no USDC, a currency its phases accepted
  for:
  - notes
- id: noupgrade
  source: '0x9074664f323f6d83d86ebdae391c532ac48bf703'
  file: src/IDO/services/IDO.service.immutable.sol
  lines:
  - 7
  - 8
  has: revert("Not Supported");
  says: the upgrade authorisation of this code always reverts
  for:
  - upgradeable
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-9cec4814, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-113, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Refuter agrees: dormant (the sale ended in May 2024; cap left is below a minimum buy), phases need
    the registry verifier''s ECDSA signature, and the registry owner can replace the verifier and kick off a new
    phase; not upgradeable. PQ-17 INFORMATIONAL.'
- who: "reader-113"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: _signatureVerification (IDO.service.sol:584-590) requires ECDSA signer == registry getVerifier; setv-owner succeeds; end, kickoffPhase 5 and invest-cap revert show the path dormant"
  claims: "d9a9f90b758e3ad40328ebddd0283f4fcc8028c80b71099b56d2ac754efb218e"
related: []
---

## What happens

This sale adds phases and admits whitelist buyers only with an ECDSA signature from its registry's verifier. Its phases ended in May 2024 and a minimum buy exceeds the cap left, so the path is dormant; the owner can raise the cap and add a phase. A verifier account with real code stops counting.

## Evidence

- [_signatureVerification](https://etherscan.io/address/0x9074664f323f6d83d86ebdae391c532ac48bf703#code) recovers the signature with ECDSA and requires the registry's getVerifier().
- The registry's [setVerifier](https://etherscan.io/address/0x3f817022740e53767cdc6dd72134b27a21d9055b#code) replaces the verifier: its owner's call succeeds and another account's reverts.
- On the [sale](https://etherscan.io/address/0x9cec48145df20cf2d65e6d50b7e5a1df75b4b826) a minimum buy reverts on the cap; the owner's kickoff can raise it; a new phase needs the verifier's signature.

## Reviewer notes

### Mechanism

setPhaseCondition (owner only) hashes the phase config and calls _signatureVerification, which recovers a 65-byte ECDSA signature and requires it to equal the registry's getVerifier(); updatePhaseCondition does the same for phases not yet kicked off. invest in a whitelist phase calls the same check on the buyer's allocation. At the block all five phases are kicked off (kickoffPhase 5, no sixth phase), the sale end is 1716051600, before the block's timestamp, and a minimum buy in phase 4 reverts on the total cap. The owner can raise the cap with kickoff and add a phase with a verifier signature, so the path is dormant, not closed. The registry owner replaces the verifier with setVerifier.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271 or another scheme for a verifier with code: _signatureVerification has only ECDSA recover, which takes only 65-byte signatures.
- Ruled out: A pending signed phase: updatePhaseCondition on phase 4 reverts with Already started and there is no phase 5.
- Ruled out: A 2,300-gas ETH exit: withdraw sends ETH with a call, and the sale holds no ETH, USDT or USDC.
- Ruled out: Another route to the verifier: the sale's upgrade reverts with Not Supported and setRegistry reverts for its owner.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
