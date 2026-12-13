---
id: contract-c3ae6e60-rotate-signer-before-migrating
format: 2
title: The mint signer must be rotated before its account takes real code
status: candidate
severity: INFORMATIONAL
justification: The owner can replace the mint signer, so its holder only has to rotate it before moving that account
  to real code.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc3ae6e60a37a5f7d6d68e60c45b1ae50da233bd4'
  code: bytecode
  code_url: https://etherscan.io/address/0xc3ae6e60a37a5f7d6d68e60c45b1ae50da233bd4#code
  proxy_of: '0xe0434735499ebcc928467031f535cb146113e6b7'
  copies: 2
  family: a5be62a94ae16016c1838884e65fdfcd
  upgradeable: 'yes'
  admin: '0x1a9e86539d3cd1495b85bcc36744c487428c6403'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 63
impact: liveness
action: Rotate the mint signer with setSigner before moving the signer's account to real code.
evidence_level: bytecode
checks:
- id: signer
  call: '0xc3ae6e60a37a5f7d6d68e60c45b1ae50da233bd4'
  fn: getSigner()(address)
  is: '0x31d4c5521878626f1bb3c7cb58acf0de00a5be97'
  says: the stored mint signer is one address
  for:
  - evidence-2
  - evidence-3
  - what
- id: signer-slot
  storage: '0xc3ae6e60a37a5f7d6d68e60c45b1ae50da233bd4'
  slot: '0x1c3'
  is: '0x31d4c5521878626f1bb3c7cb58acf0de00a5be97'
  says: that signer is the value of storage slot 451
  for:
  - evidence-1
  - evidence-2
  - what
- id: mint-ecdsa
  call: '0xc3ae6e60a37a5f7d6d68e60c45b1ae50da233bd4'
  fn: mint(bytes)()
  args:
  - 0x
  from: '0x64df855f6fbd59e688705c380041add71db9f9e1'
  reverts_with: 'ECDSA: invalid signature length'
  says: mint parses its argument as an ECDSA signature
  for:
  - evidence-1
  - what
- id: mint-wrong
  call: '0xc3ae6e60a37a5f7d6d68e60c45b1ae50da233bd4'
  fn: mint(bytes)()
  args:
  - '0x221e2ef517a8233b1b258c9b76cd6a65e9934282d951cdfdc55464cfd92ee12e22281c07b72d2f4cfd4a8a8d6e931d38b3cd2b54df4ee0033310b6e61d41aae61b'
  from: '0x64df855f6fbd59e688705c380041add71db9f9e1'
  reverts_with: Mismatched signature
  says: a signature by another key is refused
  for:
  - evidence-1
  - what
- id: mint-pass
  call: '0xc3ae6e60a37a5f7d6d68e60c45b1ae50da233bd4'
  fn: mint(bytes)()
  args:
  - '0x221e2ef517a8233b1b258c9b76cd6a65e9934282d951cdfdc55464cfd92ee12e22281c07b72d2f4cfd4a8a8d6e931d38b3cd2b54df4ee0033310b6e61d41aae61b'
  from: '0x64df855f6fbd59e688705c380041add71db9f9e1'
  override:
    '0xc3ae6e60a37a5f7d6d68e60c45b1ae50da233bd4':
      stateDiff:
        '0x00000000000000000000000000000000000000000000000000000000000001c3': '0x00000000000000000000000064df855f6fbd59e688705c380041add71db9f9e1'
  reverts_with: Insufficent eth sent
  says: with the stored signer set to the caller, that signature passes and the call moves on to the price check
  for:
  - evidence-2
  - what
- id: mint-other
  call: '0xc3ae6e60a37a5f7d6d68e60c45b1ae50da233bd4'
  fn: mint(bytes)()
  args:
  - '0x221e2ef517a8233b1b258c9b76cd6a65e9934282d951cdfdc55464cfd92ee12e22281c07b72d2f4cfd4a8a8d6e931d38b3cd2b54df4ee0033310b6e61d41aae61b'
  from: '0x64df855f6fbd59e688705c380041add71db9f9e1'
  override:
    '0xc3ae6e60a37a5f7d6d68e60c45b1ae50da233bd4':
      stateDiff:
        '0x00000000000000000000000000000000000000000000000000000000000001c3': '0x0000000000000000000000001111111111111111111111111111111111111111'
  reverts_with: Mismatched signature
  says: with the stored signer set to a third address the same signature is refused, so the comparison is against
    that value
  for:
  - evidence-2
  - what
- id: ethsign
  bytecode: '0xe0434735499ebcc928467031f535cb146113e6b7'
  has: 19457468657265756d205369676e6564204d6573736167653a0a3332
  says: the signed hash carries the Ethereum Signed Message prefix
  for:
  - what
- id: no-1271
  bytecode: '0xe0434735499ebcc928467031f535cb146113e6b7'
  has: 1626ba7e
  absent: true
  says: the ERC-1271 selector is not in the code
  for:
  - notes
- id: no-1271-old
  bytecode: '0xe0434735499ebcc928467031f535cb146113e6b7'
  has: 20c13b0b
  absent: true
  says: the older ERC-1271 selector is not in the code either
  for:
  - notes
- id: gas
  bytecode: '0xe0434735499ebcc928467031f535cb146113e6b7'
  has: 855afa
  says: the recovery passes all remaining gas to the precompile (GAS then STATICCALL)
  for:
  - notes
- id: end-check
  bytecode: '0xe0434735499ebcc928467031f535cb146113e6b7'
  has: 6101ca54421115611cd157
  says: the mint reads slot 0x1ca, compares it with the block timestamp and jumps to its revert unless it is above
  for:
  - what
- id: start-check
  bytecode: '0xe0434735499ebcc928467031f535cb146113e6b7'
  has: 6101c954421015611c8a57
  says: the mint reads slot 0x1c9 and requires the block timestamp to be above it
  for:
  - notes
- id: mint-start
  storage: '0xc3ae6e60a37a5f7d6d68e60c45b1ae50da233bd4'
  slot: '0x1c9'
  is: '1647277200'
  says: the mint start stored at slot 457
  for:
  - what
- id: mint-end
  storage: '0xc3ae6e60a37a5f7d6d68e60c45b1ae50da233bd4'
  slot: '0x1ca'
  is: '1647450000'
  says: the mint end stored at slot 458, 2022-03-16
  for:
  - what
- id: now
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getCurrentBlockTimestamp()(uint256)
  is: '1794969479'
  says: the block's own timestamp, far above the mint end
  for:
  - what
- id: set-times-owner
  call: '0xc3ae6e60a37a5f7d6d68e60c45b1ae50da233bd4'
  fn: setMintTimes(uint256,uint256)()
  args:
  - 1
  - 2
  from: '0x1a9e86539d3cd1495b85bcc36744c487428c6403'
  is: ''
  says: the owner can set a new mint window at the block
  for:
  - what
- id: set-times-stranger
  call: '0xc3ae6e60a37a5f7d6d68e60c45b1ae50da233bd4'
  fn: setMintTimes(uint256,uint256)()
  args:
  - 1
  - 2
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: missing role 0x0000000000000000000000000000000000000000000000000000000000000000
  says: anyone else is refused
  for:
  - notes
- id: owner
  call: '0xc3ae6e60a37a5f7d6d68e60c45b1ae50da233bd4'
  fn: owner()(address)
  is: '0x1a9e86539d3cd1495b85bcc36744c487428c6403'
  says: the owner is 0x1a9e86539d3cd1495b85bcc36744c487428c6403
  for:
  - action
  - justification
- id: owner-code
  code: '0x1a9e86539d3cd1495b85bcc36744c487428c6403'
  is: contract
  says: the owner is a contract, so it is not a dead address
  for:
  - notes
- id: admin
  call: '0xc3ae6e60a37a5f7d6d68e60c45b1ae50da233bd4'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x1a9e86539d3cd1495b85bcc36744c487428c6403'
  is: true
  says: the owner holds the default admin role that gates setSigner
  for:
  - action
  - justification
- id: set-signer-owner
  call: '0xc3ae6e60a37a5f7d6d68e60c45b1ae50da233bd4'
  fn: setSigner(address)()
  args:
  - '0x1111111111111111111111111111111111111111'
  from: '0x1a9e86539d3cd1495b85bcc36744c487428c6403'
  is: ''
  says: the owner's setSigner goes through at the block
  for:
  - action
  - justification
- id: set-signer-stranger
  call: '0xc3ae6e60a37a5f7d6d68e60c45b1ae50da233bd4'
  fn: setSigner(address)()
  args:
  - '0x1111111111111111111111111111111111111111'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: missing role 0x0000000000000000000000000000000000000000000000000000000000000000
  says: anyone else is refused the signer change
  for:
  - justification
- id: airdrop-owner
  call: '0xc3ae6e60a37a5f7d6d68e60c45b1ae50da233bd4'
  fn: airdropPass(address[])()
  args:
  - - '0x1111111111111111111111111111111111111111'
  from: '0x1a9e86539d3cd1495b85bcc36744c487428c6403'
  is: ''
  says: the owner can mint passes without a signature
  for:
  - what
- id: airdrop-stranger
  call: '0xc3ae6e60a37a5f7d6d68e60c45b1ae50da233bd4'
  fn: airdropPass(address[])()
  args:
  - - '0x1111111111111111111111111111111111111111'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: missing role 0x0000000000000000000000000000000000000000000000000000000000000000
  says: nobody else can
  for:
  - notes
- id: price
  call: '0xc3ae6e60a37a5f7d6d68e60c45b1ae50da233bd4'
  fn: PRICE()(uint256)
  is: '1000000000000000000'
  says: a mint costs 1 ETH
  for:
  - what
- id: minted
  call: '0xc3ae6e60a37a5f7d6d68e60c45b1ae50da233bd4'
  fn: getMinted()(uint256)
  is: '3411'
  says: 3,411 passes have been minted
  for:
  - notes
- id: supply
  call: '0xc3ae6e60a37a5f7d6d68e60c45b1ae50da233bd4'
  fn: TOTAL_SUPPLY()(uint256)
  is: '5000'
  says: the cap is 5,000
  for:
  - notes
- id: signer-eoa
  code: '0x31d4c5521878626f1bb3c7cb58acf0de00a5be97'
  is: empty
  says: the signer account holds no code at the block
  for:
  - what
- id: proxy-code
  code: '0xc3ae6e60a37a5f7d6d68e60c45b1ae50da233bd4'
  is: contract
  says: the address runs code, a proxy
  for:
  - notes
- id: impl-slot
  storage: '0xc3ae6e60a37a5f7d6d68e60c45b1ae50da233bd4'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0xe0434735499ebcc928467031f535cb146113e6b7'
  says: the proxy delegates to the implementation the card reads
  for:
  - notes
- id: mint-tx
  tx: '0xa08c842e379a044e5906d57b77f6fa2ad59436d46ffa880ec8c7a6b61e1b95ed'
  to: '0xc3ae6e60a37a5f7d6d68e60c45b1ae50da233bd4'
  ok: true
  says: a real mint to this contract succeeded
  for:
  - evidence-3
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-c3ae6e60-2, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-69, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Proxy 0xc3ae6e60 delegates to 0xe0434735 (unverified code read from bytecode): mint is the only
    recovery site, comparing the eth_sign recovery of msg.sender with the key in slot 0x1c3, whose current value
    has no code. The mint window shut on 2022-03-16 and the owner (a live 2-of-3 Safe holding DEFAULT_ADMIN_ROLE)
    can reopen it with setMintTimes and replace the key with setSigner; airdropPass mints unsigned for the owner
    only. PQ-17 migration notice, INFORMATIONAL rather than the study''s LOW: a key whose account takes real code
    stops signed minting until the owner replaces it. Two refuters agreed: the first on the mechanism, window, setter
    and dormancy, and a fresh one on the corrected text after the first flagged that the owner''s airdrop path still
    works without the signature. Card checked with tools/verify_card.py.'
- who: "reader-69"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The proxy's delegated code reads a stored signer compared with an eth_sign recovery of the caller, the mint window shut in 2022 and the owner can reopen it, and the card says the path is dormant and names the setters."
  claims: "e400c8f58399ae63c03e1abb3e676526e0ff6908395f324821110cffaeb4179e"
related: []
---

## What happens

This contract sells mint passes for 1 ETH to addresses its signer approves. A mint needs that signer's ECDSA signature, compared with a stored key. If the key's account takes real code, signed minting stops; airdrops still work. The mint window ended in 2022; the owner can reopen it.

## Evidence

- [mint](https://etherscan.io/address/0xc3ae6e60a37a5f7d6d68e60c45b1ae50da233bd4#code) takes only a signature: an empty one fails in ECDSA and any other key's is refused with "Mismatched signature".
- [getSigner](https://etherscan.io/address/0xc3ae6e60a37a5f7d6d68e60c45b1ae50da233bd4#readContract) returns 0x31D4...bE97; a call whose stored value is the caller's own key passes that same check.
- [A real mint](https://etherscan.io/tx/0xa08c842e379a044e5906d57b77f6fa2ad59436d46ffa880ec8c7a6b61e1b95ed) sent 1 ETH with a signature by that key over the minter's own address.

## Reviewer notes

### Mechanism

mint(bytes) (selector 0x7ba0e2e7) first requires the stored signer to be set, then builds keccak256(abi.encodePacked(msg.sender)) - a 20-byte pack, confirmed by recovering a real mint's signature - adds the "\x19Ethereum Signed Message:\n32" prefix and recovers the signer with OpenZeppelin's ECDSA, which forwards all remaining gas to the precompile. It compares the recovered address with the address in storage slot 451, the one getSigner() returns, and reverts "Mismatched signature" on any other. Then it requires msg.value >= 1e18 ("Insufficent eth sent"), the signature unused (mapping at slot 452), minted (slot 456) below the constant 5,000, block.timestamp above slot 457 (mint start) and below slot 458 (mint end, "Minting has ended"); it pays 1 ETH to the payout address (slot 454), refunds the rest, mints one pass (id 0) to the caller and marks the signature used. setSigner (0x6c19e783) writes slot 451 under DEFAULT_ADMIN_ROLE; the owner (slot 151) is 0x1a9e86539d3cd1495b85bcc36744c487428c6403, has that role, and setMintTimes (0x980846ce) writes slots 457 and 458 under the same role. Under EIP-8151 an account that holds an EIP-7702 delegation still recovers; only real code at the signer stops it. The code is unverified: this is read from the runtime bytecode.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: ERC-1271: absent from the code (0x1626ba7e and 0x20c13b0b), and the recovered address is compared directly with the stored one, so a signer with real code is never asked another way.
- Ruled out: Fixed gas: the recovery forwards all remaining gas to the precompile (GAS then STATICCALL, once in the code), so the mint does not fail at activation by itself.
- Ruled out: Sender gas limits: the dossier lists no replay of a real mint, so no transaction of this contract is shown failing on its sender's gas limit.
- Ruled out: Path state: the mint window ended on 2022-03-16 (slots 0x1c9 and 0x1ca, both below the block's timestamp), so the signed path is dormant at the block; the owner's setMintTimes goes through, so it is not closed for good. 3,411 of 5,000 passes are minted, so the cap does not stop it either.
- Ruled out: Direct path: airdropPass mints passes without a signature, but only the admin role can call it; that is the operator's own act, not the users' path.
- Ruled out: Copies: the row stands for two addresses with the same code; this card is this address's own, which is in use (63 calls in the last 90 days, a real mint in 2022).
- Ruled out: The signer key has no code and nonce 0 at the block: a key that never sent a transaction is presumed live.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
