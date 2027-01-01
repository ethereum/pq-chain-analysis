---
id: bridge-aa5f2fc2-rotate-signer-before-migrating
format: 2
title: "Bridge users' tokens are stuck if two of three relays take real code"
status: confirmed
severity: HIGH
justification: "If two relays take real code, tokens on their way are stuck; only a live 2-signature multisig's upgrade prevents it."
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xaa5f2fc251b1387f8b828ed66d4508215b1b6ee7'
  name: Bridge
  project: broxus
  code: verified
  code_url: https://etherscan.io/address/0x06ca62541955e2330927f0489a957df211220b04#code
  proxy_of: '0x06ca62541955e2330927f0489a957df211220b04'
  copies: 1
  upgradeable: 'yes'
  admin: '0x498b71573314b92378b4823217013a28a54ca968'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: funds-locked
unfixed: third-party
action: "Have two relays sign updateBridgeRelay to replace a relay before its account takes real code, or upgrade the bridge."
evidence_level: source
checks:
- id: count
  source: '0x06ca62541955e2330927f0489a957df211220b04'
  file: contracts/Bridge.sol
  lines:
  - 57
  - 80
  has: if (isOwner(signer)) {
  says: a signature counts when the address it recovers to is a stored relay, each relay once
  for:
  - evidence-1
  - justification
  - what
- id: ecdsa
  source: '0x06ca62541955e2330927f0489a957df211220b04'
  file: contracts/libraries/ECDSA.sol
  line: 42
  has: return ecrecover(hash, v, r, s);
  says: the signer is whatever ecrecover returns, with no other way to accept a signer
  for:
  - evidence-1
  - justification
  - what
- id: relays
  call: '0xaa5f2fc251b1387f8b828ed66d4508215b1b6ee7'
  fn: getOwners()(address[])
  is:
  - '0x2b2232e1d8a3f9b5c80f339e00457b737176cad2'
  - '0xb3afd4a211b09b5074d55df0f56ed19b25e7d162'
  - '0x7eee573266eaea18003e49d09a910a593b9a9677'
  says: the bridge stores three relays
  for:
  - evidence-1
  - what
- id: config
  call: '0xaa5f2fc251b1387f8b828ed66d4508215b1b6ee7'
  fn: getConfiguration()((uint16,uint16))
  is:
  - 0
  - 2
  says: two relay signatures are needed for an update of the bridge
  for:
  - action
  - evidence-2
- id: zero
  call: '0xaa5f2fc251b1387f8b828ed66d4508215b1b6ee7'
  fn: isRelay(address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: false
  says: the zero address is not a relay, so an empty recovery does not count
  for:
  - what
- id: rotate
  source: '0x06ca62541955e2330927f0489a957df211220b04'
  file: contracts/Bridge.sol
  lines:
  - 113
  - 136
  has: ) >= bridgeConfiguration.bridgeUpdateRequiredConfirmations,
  says: updateBridgeRelay adds or removes one relay once enough stored relays have signed it
  for:
  - action
  - evidence-2
- id: rotate-refused
  call: '0xaa5f2fc251b1387f8b828ed66d4508215b1b6ee7'
  fn: updateBridgeRelay(bytes,bytes[])()
  args:
  - 0x
  - []
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: Not enough confirmations
  says: updateBridgeRelay without relay signatures is refused
  for:
  - evidence-2
- id: lock-callback
  source: '0x133b611ee055543222a1e1e0c41298e17c64c159'
  file: contracts/examples/ProxyTokenLock.sol
  lines:
  - 117
  - 150
  has: IBridge(configuration.bridge).countRelaysSignatures(
  says: broxusBridgeCallback is public, asks the bridge to count the relay signatures, and pays the recipient named
    in the signed event
  for:
  - what
  - whose
- id: lock-gate
  source: '0x133b611ee055543222a1e1e0c41298e17c64c159'
  file: contracts/examples/ProxyTokenLock.sol
  lines:
  - 117
  - 120
  has: ) public onlyActive {
  says: broxusBridgeCallback has no caller check, only an active flag
  for:
  - justification
  - what
- id: lock-deposit
  source: '0x133b611ee055543222a1e1e0c41298e17c64c159'
  file: contracts/examples/ProxyTokenLock.sol
  lines:
  - 88
  - 110
  has: IERC20(configuration.token).universalTransferFrom(
  says: users deposit the tokens that the lock later pays out
  for:
  - whose
- id: lock-config
  call: '0x41670d468d078771f31b3c1c54dd8d4e2226e669'
  fn: configuration()(address,address,bool,uint16,uint128,uint128)
  is:
  - '0xdac17f958d2ee523a2206206994597c13d831ec7'
  - '0xaa5f2fc251b1387f8b828ed66d4508215b1b6ee7'
  - true
  - 2
  - 1
  - 1000
  says: the USDT lock names this bridge, is active, and requires two relay signatures
  for:
  - what
- id: lock-open
  call: '0x41670d468d078771f31b3c1c54dd8d4e2226e669'
  fn: broxusBridgeCallback(bytes,bytes[])()
  args:
  - 0x
  - []
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: Not enough relays signed
  says: any account reaches the signature count of the active USDT lock, and too few signatures are refused
  for:
  - what
- id: lock-usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x41670d468d078771f31b3c1c54dd8d4e2226e669'
  is: 10000000
  says: the USDT lock holds 10 USDT
  for:
  - what
- id: lock-impl
  storage: '0x41670d468d078771f31b3c1c54dd8d4e2226e669'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000133b611ee055543222a1e1e0c41298e17c64c159'
  says: the USDT lock runs the ProxyTokenLock code cited here
  for:
  - what
- id: real-sigs
  call: '0xaa5f2fc251b1387f8b828ed66d4508215b1b6ee7'
  data: '0x75217070000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000002600000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000002084d24a3b56a29ae71b8dc7000f1759a23211c40b2d92fa74d7e4055747169b62000000000000000000000000000000000000000000000000000012623036e94300000000000000000000000000000000000000000000000000000000617a92290000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000004b5e8e7ccdefc03a6b39b966494f57cb444f1ba2a0083f439c36b75302071e360000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000200000000000000000000000041670d468d078771f31b3c1c54dd8d4e2226e66900000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000000d38e9ee2bbd975bb7c8f1e68c5ea3c2fb514e34073d2efbc0d296a2b439a3cc2000000000000000000000000000000000000000000000000000000012f263380000000000000000000000000e6c0cef6da24c146b07f37674a04d5b2964854620000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000041d4e79448b13930101e110b53bbb94ca71756f6b47c38cf296cdfd28b6826caf63311793ab14bef09369647b0c6e3cbf6e9a4de0a268da4901cfd2bac837976c11c0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000417ae9cb90a38ed0a7ff868a1fdc51ca9bd78bef37ce7648e133d05dc226ddd5140e298bf6b2a0014661d30032735d97482a54aea5e74e5b2eb06118273d69e4531b00000000000000000000000000000000000000000000000000000000000000'
  is: '0x0000000000000000000000000000000000000000000000000000000000000002'
  says: the signatures of the October 2021 payout still count as two relays at the block
  for:
  - evidence-3
- id: payout
  tx: '0x93f54b2110d62dfddbeabcccc65918e625dc68d82b8c077e0cca9754bf5ed9ef'
  to: '0x41670d468d078771f31b3c1c54dd8d4e2226e669'
  ok: true
  says: a payout from the USDT lock succeeded at block 13,505,681 (28 October 2021)
  for:
  - evidence-3
- id: last-call
  tx: '0x7b5a5439be632460e9a8d10dcde8c8d93223d4abc77af68939f246ce07eec4d9'
  to: '0x41670d468d078771f31b3c1c54dd8d4e2226e669'
  ok: false
  says: the call at block 14,468,900 (27 March 2022) failed
  for:
  - notes
- id: upgrade
  call: '0x498b71573314b92378b4823217013a28a54ca968'
  fn: upgrade(address,address)()
  args:
  - '0xaa5f2fc251b1387f8b828ed66d4508215b1b6ee7'
  - '0x06ca62541955e2330927f0489a957df211220b04'
  from: '0xfad2c3b926a2751aa27b4b24acbac3b13eed9771'
  is: []
  says: the proxy admin upgrades the bridge when its owner, the team multisig, calls it
  for:
  - action
  - evidence-2
- id: upgrade-refused
  call: '0x498b71573314b92378b4823217013a28a54ca968'
  fn: upgrade(address,address)()
  args:
  - '0xaa5f2fc251b1387f8b828ed66d4508215b1b6ee7'
  - '0x06ca62541955e2330927f0489a957df211220b04'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: 'Ownable: caller is not the owner'
  says: another account cannot upgrade the bridge
  for:
  - notes
- id: safe
  call: '0xfad2c3b926a2751aa27b4b24acbac3b13eed9771'
  fn: getThreshold()(uint256)
  is: 2
  says: the owner of the proxy admin is a multisig that needs two signatures
  for:
  - evidence-2
  - what
- id: safe-used
  call: '0xfad2c3b926a2751aa27b4b24acbac3b13eed9771'
  fn: nonce()(uint256)
  is: 14
  says: the multisig has executed 14 transactions
  for:
  - notes
- id: team
  ref: https://github.com/broxus/ton-eth-bridge-contracts/blob/478fb09089a5d5271e7dcc291651b186342647c4/docs/artifacts.md#L9
  says: Broxus's own repository lists this address as its Ethereum Bridge, and the USDT token lock at line 19
  for:
  - project
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: ecrecover returns empty for an account with real code unless that account's own code vouched in the same
    transaction
  for:
  - justification
  - what
- id: relay1
  code: '0x2b2232e1d8a3f9b5c80f339e00457b737176cad2'
  is: empty
  says: relay 1 has no code at the block
  for:
  - justification
- id: relay2
  code: '0xb3afd4a211b09b5074d55df0f56ed19b25e7d162'
  is: empty
  says: relay 2 has no code at the block
  for:
  - justification
- id: relay3
  code: '0x7eee573266eaea18003e49d09a910a593b9a9677'
  is: empty
  says: relay 3 has no code at the block
  for:
  - justification
- id: usdc-empty
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x9c74e75dd1e94915b30f0f20701af9945592dbf5'
  is: 0
  says: the bridge's USDC lock holds none of its token
  for:
  - notes
- id: dai-empty
  call: '0x6b175474e89094c44da98b954eedeac495271d0f'
  fn: balanceOf(address)(uint256)
  args:
  - '0x60bfb1689e0a43e37f1c1140ce60f59c1d5e8401'
  is: 0
  says: the bridge's DAI lock holds none of its token
  for:
  - notes
- id: wbtc-empty
  call: '0x2260fac5e5542a773aa44fbcfedf7c193bc2c599'
  fn: balanceOf(address)(uint256)
  args:
  - '0xc3f5146a7f03ac79c56e50980890ad70bf4ec46c'
  is: 0
  says: the bridge's WBTC lock holds none of its token
  for:
  - notes
- id: weth-empty
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0x7af9e00d74c117bc2a0063bb54c067808e615f86'
  is: 0
  says: the bridge's WETH lock holds none of its token
  for:
  - notes
- id: lp-empty
  call: '0x5811ec00d774de2c72a51509257d50d1305358aa'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0758e8ffa90843292b19b81214d3789b19e19f38'
  is: 0
  says: the bridge's LP lock holds none of its token
  for:
  - notes
- id: repeat
  call: '0x41670d468d078771f31b3c1c54dd8d4e2226e669'
  data: '0x8fadb42800000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000260000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000200643ee0f54a1a5963ea76377b6593855b5297017944a2579de980515f62421980000000000000000000000000000000000000000000000000000116eb80e0003000000000000000000000000000000000000000000000000000000006154a11a0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000004b5e8e7ccdefc03a6b39b966494f57cb444f1ba2a0083f439c36b75302071e360000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000200000000000000000000000041670d468d078771f31b3c1c54dd8d4e2226e669000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000000b2ef4750226fc6dec8f514a150c690761c7c387ed33d4ec3bba30ffb3570bfe0000000000000000000000000000000000000000000000000000000005f5e100000000000000000000000000631f79b71a48d33bdc08570575090d1015cf78390000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000411d55722f3ce93d29f257df4376d7b32fc066e85fd2f54b078f3f7d1cbbdd74a919d41cf2b9e54e59dd881547bd212b577f0dab688b721a59bc08a039b34e54a11c0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000410c67ec31d1cea2509cdd680aef3a694b6177439cb64df2532f721577aa79bfd60dd44fd7596ee9916eaaf50c2aa39138de3a0c4a9e1157727afe8c40f0cf52981b00000000000000000000000000000000000000000000000000000000000000'
  at: 14468899
  reverts_with: Already processed
  says: the call at block 14,468,900 repeats a payout already made
  for:
  - notes
- id: drain
  tx: '0x65231eef61584ffdab7190cd888b381a4bbabc29f273a1dfb2345ac1670efe1c'
  to: '0xfad2c3b926a2751aa27b4b24acbac3b13eed9771'
  ok: true
  says: the multisig transaction that moved the USDT lock's balance out, at block 13,512,218
  for:
  - what
- id: lock-before
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x41670d468d078771f31b3c1c54dd8d4e2226e669'
  at: 13512217
  is: 8572935656927
  says: the USDT lock held about 8.57 million USDT one block before the team's withdrawal
  for:
  - what
- id: lock-drained
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x41670d468d078771f31b3c1c54dd8d4e2226e669'
  at: 13512218
  is: 0
  says: the USDT lock was empty after the multisig transaction of 29 October 2021
  for:
  - what
- id: deposit
  tx: '0xcf1264c087aaa0e7fa4e9e9bf5a83613d53feb73d4297371e7a0e48ce2ab8c04'
  to: '0x41670d468d078771f31b3c1c54dd8d4e2226e669'
  ok: true
  says: a call to the lock in April 2022 deposited the 10 USDT it holds
  for:
  - what
- id: mint-config
  call: '0xdceeae4492732c04b5224841286bf7146aa299df'
  fn: configuration()(address,address,bool,uint16,uint128,uint128)
  is:
  - '0xdb3c2515da400e11bcaf84f3b5286f18fff1868f'
  - '0xaa5f2fc251b1387f8b828ed66d4508215b1b6ee7'
  - true
  - 2
  - 0
  - 1000
  says: the wrapped TON minter trusts this bridge, is active and needs two relay signatures
  for:
  - what
- id: mint-supply
  call: '0xdb3c2515da400e11bcaf84f3b5286f18fff1868f'
  fn: totalSupply()(uint256)
  is: 244608708865000
  says: about 244,608 wrapped TON exist
  for:
  - notes
- id: mint-open
  call: '0xdceeae4492732c04b5224841286bf7146aa299df'
  fn: broxusBridgeCallback(bytes,bytes[])()
  args:
  - 0x
  - []
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: Not enough relays signed
  says: any sender reaches the signature count of the minter
  for:
  - what
- id: safe-owners
  call: "0xfad2c3b926a2751aa27b4b24acbac3b13eed9771"
  fn: "getOwners()(address[])"
  is: ["0x73de2bda50339061d0710fc0d4b614d3c22a60e9", "0x8e096e9bfb6bf33de549cb6f1f35af1ac6edef8d", "0xb083c5ad9b7eea0fc4bdea56ccf0462fd905752d"]
  says: "that multisig has 3 owners"
  for: [justification, action, notes]
- id: lock-repoint
  call: "0x41670d468d078771f31b3c1c54dd8d4e2226e669"
  data: "0xed528109000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec7000000000000000000000000222222222222222222222222222222222222222200000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000003e8"
  from: "0xfad2c3b926a2751aa27b4b24acbac3b13eed9771"
  is: "0x"
  says: "the multisig can point the USDT lock at another bridge"
  for: [justification, action, notes]
- id: lock-repoint-other
  call: "0x41670d468d078771f31b3c1c54dd8d4e2226e669"
  data: "0xed528109000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec7000000000000000000000000222222222222222222222222222222222222222200000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000003e8"
  from: "0x1111111111111111111111111111111111111111"
  reverts: true
  says: "another account cannot"
  for: [justification, action, notes]
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
related: []
reviews:
- who: r-aa5f2fc2, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-1 and what-2: ''a relay account with real code cannot vouch there'' is false. Its own code
    can vouch in the same transaction. Say that a user who submits a payout cannot make a relay vouch, so the relay''s
    signature does not count unless its account vouches in that transaction, and drop the unqualified ''until the
    admin acts''.; what-3: the card presents the USDT lock as running. Say that the team''s multisig emptied it
    in October 2021 (about 8.57 million USDT) and that it now holds 10 USDT from  (the card was edited after this
    answer)'
- who: reader-189, the reader who settled the row (also its author)
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: moved to rotate-signer-before-migrating (same pattern): Broxus''s bridge proxy stores three relays;
    token contracts pay or mint on two of their signatures, which anyone submits, and the set changes only by two
    relay signatures or an upgrade. PQ-17 INFORMATIONAL, liveness, unfixed third-party (owner''s 2026-12-19 ruling).
    Open but little used: the team emptied the USDT lock in October 2021. Refuter disagreed on three sentences;
    corrected.'
- who: "reader-189"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks and header facts re-ran ok, no duplicate. moved to rotate-signer-before-migrating (same pattern): Broxus's bridge proxy stores three relays; token contracts pay or mint on two of their signatur"
  claims: "0bc41f44373610ac633980b2d02f2f25055032bedf12fb6db27037a73cc523fe"
- who: "skylenet:T-01a2bf91-99cb-70cb-8be2-5f00e3de5956, DeepSeek"
  date: 2026-12-29
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks count/ecdsa/relays/config, lock balances (USDT 10; others 0), Safe 2/3 upgrade and lock-repoint settle the 2-of-3 relay lock; the other PQ-5 card is quantum forgery, not duplicate."
  claims: "019beea924a75216cfb3463a0c083e529cecc4c91cb928b7ec6bb76297158273"
---

## What happens

Token contracts pay or mint to users on two signatures of this bridge's three relays. If two relays' accounts take real code, payouts and mints stop: tokens users sent are stuck, and they can't make a relay vouch. The team emptied the USDT lock in October 2021. It holds 10 USDT and is still on.

## Evidence

- [countRelaysSignatures](https://etherscan.io/address/0x06ca62541955e2330927f0489a957df211220b04#code) recovers each signature with ECDSA and counts it if the address is one of the three stored relays.
- [updateBridgeRelay](https://etherscan.io/address/0x06ca62541955e2330927f0489a957df211220b04#code) adds or removes a relay on two relay signatures; a [2-signature multisig](https://etherscan.io/address/0xfad2c3b926a2751aa27b4b24acbac3b13eed9771) can upgrade the bridge.
- [A USDT payout](https://etherscan.io/tx/0x93f54b2110d62dfddbeabcccc65918e625dc68d82b8c077e0cca9754bf5ed9ef) succeeded in October 2021; its two relay signatures still count today.

## Reviewer notes

### Mechanism

The proxy runs Bridge (0x06ca6254). countRelaysSignatures (Bridge.sol, lines 57-80) recovers each signature with ecrecover and counts it if isOwner(signer), each relay once. The bridge pays nothing itself: a token lock (ProxyTokenLock, 0x133b611e) calls it in broxusBridgeCallback (lines 117-150), which any caller can send, requires its own requiredConfirmations (2) and transfers the token to the recipient in the signed event. updateBridgeRelay (lines 113-136) adds or removes one relay per signed update and needs bridgeUpdateRequiredConfirmations (2). With one relay on real code the other two still suffice, if both sign; with two, neither payouts nor updates pass. The ways out are then an upgrade (ProxyAdmin 0x498b7157, owned by Safe 0xfad2c3b9, 2 signatures), or that Safe pointing each lock at another bridge with setConfiguration. A relay's own code could vouch in the submitting transaction, but a user cannot bring that about. State: open, little used. The USDT lock is active and holds 10 USDT, deposited in April 2022; the wrapped-TON minter 0xdceeae44 is active too (244,608 exist); the USDC, DAI, WBTC, WETH and LP locks hold none of their token. Last payout found: block 13,505,681 (2021-10-28); the Safe took about 8.57 million USDT out of the lock at block 13,512,218. The last call, at block 14,468,900, failed: it repeats a payout already made.

Amended text: those who lose can't make the signer vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17). Rated HIGH (#6011): users deposit into the locks and get paid only on the relays' signatures. The live multisig can upgrade the bridge or point the locks at another one: an update path, not a way out users can take.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for a relay: none in Bridge.sol or ECDSA.sol.
- Ruled out: a signature relied on and checked later: users act on the other chain before the relays sign; this is a bridge message to redeem.
- Ruled out: a direct setter: the bridge's own admin (the Safe) has transferAdmin and externalCallEth, neither writes the relay set.
- Ruled out: a fixed gas amount: Solidity's ecrecover forwards the remaining gas.
- Ruled out: an empty recovery that passes: the zero address is not a relay (zero).

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: re-rated from INFORMATIONAL to HIGH and moved back to triage/ as a candidate, without its old reviews: users' money comes back only on the signature, and an operator's own choice to pay is no way out for them (the census's rule on #6055; #6011).
- 2026-12-28: the multisig's owners and its call to a lock are now read (#6034).
