---
id: lockmintbridge-891aefd9-rotate-signer-before-migrating
format: 2
title: Old bridge code needs its signer key rotated before it takes real code
status: confirmed
severity: INFORMATIONAL
justification: Once a token is enabled again, withdrawals stop if the signer takes real code; the admin can replace
  it first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x891aefd9b384544694f47ff83c5b34e950eaf888'
  name: LockMintBridge
  code: verified
  code_url: https://etherscan.io/address/0x891aefd9b384544694f47ff83c5b34e950eaf888#code
  copies: 1
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setSigner, or keep every token disabled, before the signer's account takes real
  code.
evidence_level: source
checks:
- id: slot-then
  storage: '0xa112d1bfd43fcfbf2be2ebfcaebd6b6db73aad8b'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000891aefd9b384544694f47ff83c5b34e950eaf888'
  at: 15254843
  says: the bridge proxy's EIP-1967 slot pointed to this code before block 15,254,844
  for:
  - what
- id: slot-now
  storage: '0xa112d1bfd43fcfbf2be2ebfcaebd6b6db73aad8b'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000005436d275778545797bd4ce388199d450c914188c'
  says: at the block the bridge proxy runs another implementation, 0x5436d275
  for:
  - what
- id: upgrade-in
  tx: '0xc2925f56d62e2265b5f73563610274bf76b704c00c046711dcd2fc5719147d3b'
  to: '0xa112d1bfd43fcfbf2be2ebfcaebd6b6db73aad8b'
  ok: true
  says: the upgradeTo that pointed the proxy at this code at block 15,215,245
  for:
  - notes
- id: upgrade-away
  tx: '0xb9138db90d3d6260ff752a15af942d0b7f6d53424a5bbaefef1faab7c2911631'
  to: '0xa112d1bfd43fcfbf2be2ebfcaebd6b6db73aad8b'
  ok: true
  says: the upgradeTo that moved the proxy off this code succeeded
  for:
  - notes
- id: setsigner
  source: '0x891aefd9b384544694f47ff83c5b34e950eaf888'
  file: contracts/Bridge.sol
  line: 175
  has: function setSigner(address _signer) external onlyAdmin
  says: setSigner replaces the stored signer and is limited to ADMIN_ROLE holders
  for:
  - action
  - evidence-2
  - justification
- id: en-1
  call: '0x891aefd9b384544694f47ff83c5b34e950eaf888'
  fn: tokensEnabled(address)(bool)
  args:
  - '0x116172b2482c5dc3e6f445c16ac13367ac3fcd35'
  is: false
  says: token 0x116172b2 is not enabled on this implementation
  for:
  - what
- id: bal-1
  call: '0x116172b2482c5dc3e6f445c16ac13367ac3fcd35'
  fn: balanceOf(address)(uint256)
  args:
  - '0x891aefd9b384544694f47ff83c5b34e950eaf888'
  is: 0
  says: this implementation holds none of token 0x116172b2
  for:
  - what
- id: px-1
  call: '0xa112d1bfd43fcfbf2be2ebfcaebd6b6db73aad8b'
  fn: tokensEnabled(address)(bool)
  args:
  - '0x116172b2482c5dc3e6f445c16ac13367ac3fcd35'
  is: true
  says: token 0x116172b2 is enabled on the bridge proxy
  for:
  - notes
- id: en-2
  call: '0x891aefd9b384544694f47ff83c5b34e950eaf888'
  fn: tokensEnabled(address)(bool)
  args:
  - '0x1ae27d9068dadf10f611367332d162d184ed3414'
  is: false
  says: token 0x1ae27d90 is not enabled on this implementation
  for:
  - what
- id: bal-2
  call: '0x1ae27d9068dadf10f611367332d162d184ed3414'
  fn: balanceOf(address)(uint256)
  args:
  - '0x891aefd9b384544694f47ff83c5b34e950eaf888'
  is: 0
  says: this implementation holds none of token 0x1ae27d90
  for:
  - what
- id: px-2
  call: '0xa112d1bfd43fcfbf2be2ebfcaebd6b6db73aad8b'
  fn: tokensEnabled(address)(bool)
  args:
  - '0x1ae27d9068dadf10f611367332d162d184ed3414'
  is: true
  says: token 0x1ae27d90 is enabled on the bridge proxy
  for:
  - notes
- id: en-3
  call: '0x891aefd9b384544694f47ff83c5b34e950eaf888'
  fn: tokensEnabled(address)(bool)
  args:
  - '0x2c29daace6aa05e3b65743efd61f8a2c448302a3'
  is: false
  says: token 0x2c29daac is not enabled on this implementation
  for:
  - what
- id: bal-3
  call: '0x2c29daace6aa05e3b65743efd61f8a2c448302a3'
  fn: balanceOf(address)(uint256)
  args:
  - '0x891aefd9b384544694f47ff83c5b34e950eaf888'
  is: 0
  says: this implementation holds none of token 0x2c29daac
  for:
  - what
- id: px-3
  call: '0xa112d1bfd43fcfbf2be2ebfcaebd6b6db73aad8b'
  fn: tokensEnabled(address)(bool)
  args:
  - '0x2c29daace6aa05e3b65743efd61f8a2c448302a3'
  is: true
  says: token 0x2c29daac is enabled on the bridge proxy
  for:
  - notes
- id: en-4
  call: '0x891aefd9b384544694f47ff83c5b34e950eaf888'
  fn: tokensEnabled(address)(bool)
  args:
  - '0x398b09b68aec6c58e28ade6147dac2ecc6789737'
  is: false
  says: token 0x398b09b6 is not enabled on this implementation
  for:
  - what
- id: bal-4
  call: '0x398b09b68aec6c58e28ade6147dac2ecc6789737'
  fn: balanceOf(address)(uint256)
  args:
  - '0x891aefd9b384544694f47ff83c5b34e950eaf888'
  is: 0
  says: this implementation holds none of token 0x398b09b6
  for:
  - what
- id: px-4
  call: '0xa112d1bfd43fcfbf2be2ebfcaebd6b6db73aad8b'
  fn: tokensEnabled(address)(bool)
  args:
  - '0x398b09b68aec6c58e28ade6147dac2ecc6789737'
  is: true
  says: token 0x398b09b6 is enabled on the bridge proxy
  for:
  - notes
- id: en-5
  call: '0x891aefd9b384544694f47ff83c5b34e950eaf888'
  fn: tokensEnabled(address)(bool)
  args:
  - '0x3d147cd9ac957b2a5f968de9d1c6b9d0872286a0'
  is: false
  says: token 0x3d147cd9 is not enabled on this implementation
  for:
  - what
- id: bal-5
  call: '0x3d147cd9ac957b2a5f968de9d1c6b9d0872286a0'
  fn: balanceOf(address)(uint256)
  args:
  - '0x891aefd9b384544694f47ff83c5b34e950eaf888'
  is: 0
  says: this implementation holds none of token 0x3d147cd9
  for:
  - what
- id: px-5
  call: '0xa112d1bfd43fcfbf2be2ebfcaebd6b6db73aad8b'
  fn: tokensEnabled(address)(bool)
  args:
  - '0x3d147cd9ac957b2a5f968de9d1c6b9d0872286a0'
  is: true
  says: token 0x3d147cd9 is enabled on the bridge proxy
  for:
  - notes
- id: en-6
  call: '0x891aefd9b384544694f47ff83c5b34e950eaf888'
  fn: tokensEnabled(address)(bool)
  args:
  - '0x55a90f0eb223f3b2c0c0759f375734c48220decb'
  is: false
  says: token 0x55a90f0e is not enabled on this implementation
  for:
  - what
- id: bal-6
  call: '0x55a90f0eb223f3b2c0c0759f375734c48220decb'
  fn: balanceOf(address)(uint256)
  args:
  - '0x891aefd9b384544694f47ff83c5b34e950eaf888'
  is: 0
  says: this implementation holds none of token 0x55a90f0e
  for:
  - what
- id: px-6
  call: '0xa112d1bfd43fcfbf2be2ebfcaebd6b6db73aad8b'
  fn: tokensEnabled(address)(bool)
  args:
  - '0x55a90f0eb223f3b2c0c0759f375734c48220decb'
  is: true
  says: token 0x55a90f0e is enabled on the bridge proxy
  for:
  - notes
- id: en-7
  call: '0x891aefd9b384544694f47ff83c5b34e950eaf888'
  fn: tokensEnabled(address)(bool)
  args:
  - '0x7e141940932e3d13bfa54b224cb4a16510519308'
  is: false
  says: token 0x7e141940 is not enabled on this implementation
  for:
  - what
- id: bal-7
  call: '0x7e141940932e3d13bfa54b224cb4a16510519308'
  fn: balanceOf(address)(uint256)
  args:
  - '0x891aefd9b384544694f47ff83c5b34e950eaf888'
  is: 0
  says: this implementation holds none of token 0x7e141940
  for:
  - what
- id: px-7
  call: '0xa112d1bfd43fcfbf2be2ebfcaebd6b6db73aad8b'
  fn: tokensEnabled(address)(bool)
  args:
  - '0x7e141940932e3d13bfa54b224cb4a16510519308'
  is: true
  says: token 0x7e141940 is enabled on the bridge proxy
  for:
  - notes
- id: en-8
  call: '0x891aefd9b384544694f47ff83c5b34e950eaf888'
  fn: tokensEnabled(address)(bool)
  args:
  - '0x8616e8ea83f048ab9a5ec513c9412dd2993bce3f'
  is: false
  says: token 0x8616e8ea is not enabled on this implementation
  for:
  - what
- id: bal-8
  call: '0x8616e8ea83f048ab9a5ec513c9412dd2993bce3f'
  fn: balanceOf(address)(uint256)
  args:
  - '0x891aefd9b384544694f47ff83c5b34e950eaf888'
  is: 0
  says: this implementation holds none of token 0x8616e8ea
  for:
  - what
- id: px-8
  call: '0xa112d1bfd43fcfbf2be2ebfcaebd6b6db73aad8b'
  fn: tokensEnabled(address)(bool)
  args:
  - '0x8616e8ea83f048ab9a5ec513c9412dd2993bce3f'
  is: true
  says: token 0x8616e8ea is enabled on the bridge proxy
  for:
  - notes
- id: en-9
  call: '0x891aefd9b384544694f47ff83c5b34e950eaf888'
  fn: tokensEnabled(address)(bool)
  args:
  - '0x8c414cb8a9af9f7b03673e93df73c23c1aa05b4e'
  is: false
  says: token 0x8c414cb8 is not enabled on this implementation
  for:
  - what
- id: bal-9
  call: '0x8c414cb8a9af9f7b03673e93df73c23c1aa05b4e'
  fn: balanceOf(address)(uint256)
  args:
  - '0x891aefd9b384544694f47ff83c5b34e950eaf888'
  is: 0
  says: this implementation holds none of token 0x8c414cb8
  for:
  - what
- id: px-9
  call: '0xa112d1bfd43fcfbf2be2ebfcaebd6b6db73aad8b'
  fn: tokensEnabled(address)(bool)
  args:
  - '0x8c414cb8a9af9f7b03673e93df73c23c1aa05b4e'
  is: true
  says: token 0x8c414cb8 is enabled on the bridge proxy
  for:
  - notes
- id: en-10
  call: '0x891aefd9b384544694f47ff83c5b34e950eaf888'
  fn: tokensEnabled(address)(bool)
  args:
  - '0x95e0e6230e9e965a4f12ede5ba8238aa04a85bc6'
  is: false
  says: token 0x95e0e623 is not enabled on this implementation
  for:
  - what
- id: bal-10
  call: '0x95e0e6230e9e965a4f12ede5ba8238aa04a85bc6'
  fn: balanceOf(address)(uint256)
  args:
  - '0x891aefd9b384544694f47ff83c5b34e950eaf888'
  is: 0
  says: this implementation holds none of token 0x95e0e623
  for:
  - what
- id: px-10
  call: '0xa112d1bfd43fcfbf2be2ebfcaebd6b6db73aad8b'
  fn: tokensEnabled(address)(bool)
  args:
  - '0x95e0e6230e9e965a4f12ede5ba8238aa04a85bc6'
  is: true
  says: token 0x95e0e623 is enabled on the bridge proxy
  for:
  - notes
- id: en-11
  call: '0x891aefd9b384544694f47ff83c5b34e950eaf888'
  fn: tokensEnabled(address)(bool)
  args:
  - '0xdb298285fe4c5410b05390ca80e8fbe9de1f259b'
  is: false
  says: token 0xdb298285 is not enabled on this implementation
  for:
  - what
- id: bal-11
  call: '0xdb298285fe4c5410b05390ca80e8fbe9de1f259b'
  fn: balanceOf(address)(uint256)
  args:
  - '0x891aefd9b384544694f47ff83c5b34e950eaf888'
  is: 0
  says: this implementation holds none of token 0xdb298285
  for:
  - what
- id: px-11
  call: '0xa112d1bfd43fcfbf2be2ebfcaebd6b6db73aad8b'
  fn: tokensEnabled(address)(bool)
  args:
  - '0xdb298285fe4c5410b05390ca80e8fbe9de1f259b'
  is: true
  says: token 0xdb298285 is enabled on the bridge proxy
  for:
  - notes
- id: en-12
  call: '0x891aefd9b384544694f47ff83c5b34e950eaf888'
  fn: tokensEnabled(address)(bool)
  args:
  - '0xf4e8ba79d058fff263fd043ef50e1010c1bdf991'
  is: false
  says: token 0xf4e8ba79 is not enabled on this implementation
  for:
  - what
- id: bal-12
  call: '0xf4e8ba79d058fff263fd043ef50e1010c1bdf991'
  fn: balanceOf(address)(uint256)
  args:
  - '0x891aefd9b384544694f47ff83c5b34e950eaf888'
  is: 0
  says: this implementation holds none of token 0xf4e8ba79
  for:
  - what
- id: px-12
  call: '0xa112d1bfd43fcfbf2be2ebfcaebd6b6db73aad8b'
  fn: tokensEnabled(address)(bool)
  args:
  - '0xf4e8ba79d058fff263fd043ef50e1010c1bdf991'
  is: true
  says: token 0xf4e8ba79 is enabled on the bridge proxy
  for:
  - notes
- id: signer-here
  storage: '0x891aefd9b384544694f47ff83c5b34e950eaf888'
  slot: '0xfc'
  is: '0x000000000000000000000000babe32f532698f384ddaa61d8a14a07ab2e515eb'
  says: this address stores the signer 0xbabe32f5 (slot 252), set by initialize
  for:
  - what
- id: signer-eoa
  code: '0xbabe32f532698f384ddaa61d8a14a07ab2e515eb'
  is: empty
  says: the signer has no code
  for:
  - notes
- id: signer-live
  nonce: '0xbabe32f532698f384ddaa61d8a14a07ab2e515eb'
  min: 240
  says: the signer has sent at least 240 transactions, so it is a real, used key
  for:
  - notes
- id: admin-role
  call: '0x891aefd9b384544694f47ff83c5b34e950eaf888'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xa49807205ce4d355092ef5a8a18f56e8913cf4a201fbe287825b095693c21775'
  - '0x420220b72bbd307db8615e7aa0eadca399cf2fc0'
  is: true
  says: 0x420220b7 holds ADMIN_ROLE on this address
  for:
  - evidence-2
  - justification
- id: admin-eoa
  code: '0x420220b72bbd307db8615e7aa0eadca399cf2fc0'
  is: empty
  says: the admin has no code
  for:
  - notes
- id: admin-live
  nonce: '0x420220b72bbd307db8615e7aa0eadca399cf2fc0'
  min: 124
  says: the admin has sent at least 124 transactions
  for:
  - notes
- id: enable-ok
  call: '0x891aefd9b384544694f47ff83c5b34e950eaf888'
  from: '0x420220b72bbd307db8615e7aa0eadca399cf2fc0'
  data: '0xfeaef9bd0000000000000000000000007e141940932e3d13bfa54b224cb4a165105193080000000000000000000000000000000000000000000000000000000000000001'
  is: 0x
  says: 'setTokenEnabled(token, true) from the admin succeeds: the token gate can be reopened'
  for:
  - action
  - evidence-2
  - what
- id: enable-gate
  call: '0x891aefd9b384544694f47ff83c5b34e950eaf888'
  from: '0x000000000000000000000000000000000000dEaD'
  data: '0xfeaef9bd0000000000000000000000007e141940932e3d13bfa54b224cb4a165105193080000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: '0x08c379a0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000024e41000000000000000000000000000000000000000000000000000000000000'
  says: an account without ADMIN_ROLE cannot enable a token
  for:
  - evidence-2
  - what
- id: reaches-signature
  call: '0x891aefd9b384544694f47ff83c5b34e950eaf888'
  data: '0xced81edc000000000000000000000000420220b72bbd307db8615e7aa0eadca399cf2fc00000000000000000000000007e141940932e3d13bfa54b224cb4a1651051930800000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000041111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000000000000000'
  override:
    '0x891aefd9b384544694f47ff83c5b34e950eaf888':
      stateDiff:
        '0x45d6d68a12ee7b04a8bd6c5fe17dca38e3603a87f9712e138d92b5a676f2e47d': '0x0000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: Invalid signature
  says: with tokensEnabled[0x7e141940] set as the admin can set it, the same withdraw passes every guard and fails
    only at the signer comparison
  for:
  - action
  - what
- id: withdraw-today
  call: '0x891aefd9b384544694f47ff83c5b34e950eaf888'
  data: '0xced81edc000000000000000000000000420220b72bbd307db8615e7aa0eadca399cf2fc00000000000000000000000007e141940932e3d13bfa54b224cb4a1651051930800000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000041111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000000000000000'
  reverts_with: Token not supported
  says: today the withdraw stops at the token gate
  for:
  - what
- id: recover
  source: '0x891aefd9b384544694f47ff83c5b34e950eaf888'
  file: contracts/Bridge.sol
  line: 153
  has: getSignatureAddress(message, signature) == signer
  says: withdraw accepts only an ECDSA recovery equal to the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: pays-out
  source: '0x891aefd9b384544694f47ff83c5b34e950eaf888'
  file: contracts/LockMintBridge.sol
  lines:
  - 95
  - 98
  has: IHandleToken(token).transfer(
  says: after the signature check, withdraw transfers the token to the recipient
  for:
  - evidence-1
  - what
- id: proxy-now
  storage: '0xa112d1bfd43fcfbf2be2ebfcaebd6b6db73aad8b'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000005436d275778545797bd4ce388199d450c914188c'
  says: the bridge proxy now runs 0x5436d275
  for:
  - notes
- id: eth-zero
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x891aefd9b384544694f47ff83c5b34e950eaf888'
  is: 0
  says: this address holds no ETH
  for:
  - what
- id: rotate-ok
  call: '0x891aefd9b384544694f47ff83c5b34e950eaf888'
  from: '0x420220b72bbd307db8615e7aa0eadca399cf2fc0'
  data: '0x6c19e783000000000000000000000000000000000000000000000000000000000000dead'
  is: 0x
  says: 'setSigner from the admin 0x420220b7 succeeds: it can replace the signer'
  for:
  - action
  - evidence-2
  - justification
- id: rotate-gate
  call: '0x891aefd9b384544694f47ff83c5b34e950eaf888'
  from: '0x000000000000000000000000000000000000dEaD'
  data: '0x6c19e783000000000000000000000000000000000000000000000000000000000000dead'
  reverts_with: '0x08c379a0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000024e41000000000000000000000000000000000000000000000000000000000000'
  says: setSigner from an account without ADMIN_ROLE reverts
  for:
  - evidence-2
- id: no1271
  selector: '0x891aefd9b384544694f47ff83c5b34e950eaf888'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 isValidSignature entry point
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-891aefd9, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: refuted
  note: 'disagree: justification: ''Withdrawals stop only if the signer''s account takes real code'' is false at
    the block, since withdraw already reverts at the token gate; say ''If a token is enabled again, withdrawals
    stop once the signer''s account takes real code; the admin can replace the signer first.'' (the card was edited
    after this answer)'
- who: reader-113, the reader who settled the row (also its author)
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Dormant PQ-17 notice, not a removal: the retired implementation keeps the real signer and a live
    admin who can enable a token and replace the signer (LESSONS.md 2026-12-11). Refuter''s and verifier''s wording
    notes applied.'
- who: "reader-113"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: withdraw checks ECDSA recovery == signer (Bridge.sol:153), signer 0xbabe32f5 is a live EOA; tokens off here (en-1..12), admin can re-enable and rotate (enable-ok, rotate-ok): dormant"
  claims: "7e7be4872738d9e32348195fc15c59e2d35108c8d54e06389f432b1803b4098c"
related: []
---

## What happens

This retired bridge implementation sends tokens on a withdraw its signer signs with ECDSA. The path is dormant: the tokens its old proxy uses are not enabled here and it holds none; the admin can enable one. If the signer's account takes real code, withdrawals fail; an EIP-7702 delegation works.

## Evidence

- [withdraw](https://etherscan.io/address/0x891aefd9b384544694f47ff83c5b34e950eaf888#code) compares the ECDSA-recovered address with the stored signer, then transfers the token to the recipient.
- [setSigner and setTokenEnabled](https://etherscan.io/address/0x891aefd9b384544694f47ff83c5b34e950eaf888#code) are limited to ADMIN_ROLE, which the account 0x420220b7 still holds here.

## Reviewer notes

### Mechanism

withdraw (Bridge.sol lines 131-157) requires an enabled token (line 140), then compares the ECDSA-recovered address with the stored signer (line 153); LockMintBridge.sol lines 95-98 then transfer the token. The stored signer 0xbabe32f5 has no code and a nonce of at least 240. The account 0x420220b7 (no code, nonce at least 124) holds ADMIN_ROLE here; setSigner and setTokenEnabled from it succeed in simulated calls and revert with NA from an account without the role. With a token enabled by a storage override, the same withdraw reverts only at 'Invalid signature'. Proxy 0xa112d1bf ran this code until block 15,254,844 and now runs 0x5436d275.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271: the code has no isValidSignature(bytes32,bytes) entry point, so only an ECDSA signature from the signer passes.
- Ruled out: Removal as unused: the signer is set and the admin can enable a token here, so the path is dormant, not closed.
- Ruled out: Holdings: no ETH and a zero balance of each of the 12 tokens enabled on the old proxy; none of them is enabled here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
