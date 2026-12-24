---
id: bridgeeth-e9c6e84b-own-signature-only-exit
format: 2
title: Crazy Rich Coin bridge cannot credit users whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: "Breaks only if the signer moves to real code; the admin sends mint and earns nothing, so no-vouch stays."
category: migration-notice
pattern: PQ-16
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe9c6e84b791d262f2d517d99a8697b9f1d970ecc'
  name: BridgeEth
  code: verified
  code_url: https://etherscan.io/address/0xe9c6e84b791d262f2d517d99a8697b9f1d970ecc#code
  copies: 1
  upgradeable: 'no'
  admin: '0x7d6ebe02210a842afbc22b7082ba0df624c199eb'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
unfixed: no-vouch
action: Ask the admin to credit a bridged amount before you move the account that signs for it to real code.
evidence_level: source
checks:
- id: gate
  source: '0xe9c6e84b791d262f2d517d99a8697b9f1d970ecc'
  file: BridgeEth.sol
  has: require(msg.sender == admin, "only admin");
  says: mint can be sent by the admin alone
  line: 144
  for:
  - action
  - evidence-1
  - justification
  - what
- id: own
  source: '0xe9c6e84b791d262f2d517d99a8697b9f1d970ecc'
  file: BridgeEth.sol
  has: require(recoverSigner(message, signature) == to , 'wrong signature');
  says: the signature must recover to the user that mint credits
  line: 146
  for:
  - action
  - evidence-1
  - justification
  - what
- id: recover
  source: '0xe9c6e84b791d262f2d517d99a8697b9f1d970ecc'
  file: BridgeEth.sol
  has: return ecrecover(message, v, r, s);
  says: the signer is recovered with ecrecover, with no other path
  line: 180
  for:
  - evidence-1
  - what
- id: credit
  source: '0xe9c6e84b791d262f2d517d99a8697b9f1d970ecc'
  file: BridgeEth.sol
  has: accounts[to] += amount;
  says: mint adds the amount to the user's credit
  line: 150
  for:
  - action
  - what
  - whose
- id: withdraw
  source: '0xe9c6e84b791d262f2d517d99a8697b9f1d970ecc'
  file: BridgeEth.sol
  has: uint256 amount = accounts[msg.sender];
  says: withdraw pays the caller its credit and takes no signature
  lines:
  - 120
  - 126
  for:
  - evidence-3
- id: payer
  source: '0xe9c6e84b791d262f2d517d99a8697b9f1d970ecc'
  file: BridgeEth.sol
  has: if(2000000000000000000000000000 - token.balanceOf(address(this)) > amount) return address(this);
  says: the payer is chosen by free room under 2 billion tokens
  line: 76
  for:
  - evidence-3
- id: from-reserve
  source: '0xe9c6e84b791d262f2d517d99a8697b9f1d970ecc'
  file: BridgeEth.sol
  has: bool succ = token.transferFrom(reserve, msg.sender, amount);
  says: a reserve pays through its allowance to the bridge
  line: 129
  for:
  - notes
- id: sweep
  source: '0xe9c6e84b791d262f2d517d99a8697b9f1d970ecc'
  file: BridgeEth.sol
  has: bool succ = token.transfer(msg.sender, amount);
  says: the admin can take the bridge's tokens out
  lines:
  - 206
  - 211
  for:
  - notes
- id: admin
  call: '0xe9c6e84b791d262f2d517d99a8697b9f1d970ecc'
  fn: admin()(address)
  is: '0x7D6EbE02210a842afbC22b7082BA0Df624c199eB'
  says: the admin at the block
  for:
  - what
- id: admin-code
  code: '0x7d6ebe02210a842afbc22b7082ba0df624c199eb'
  is: empty
  says: the admin has no code, so it can send transactions
  for:
  - notes
- id: admin-nonce
  nonce: '0x7d6ebe02210a842afbc22b7082ba0df624c199eb'
  is: 11
  says: the admin had sent 11 transactions at the block
  for:
  - what
- id: admin-before
  nonce: '0x7d6ebe02210a842afbc22b7082ba0df624c199eb'
  is: 10
  at: 18668879
  says: it had sent 10 before block 18,668,880
  for:
  - what
- id: admin-last
  nonce: '0x7d6ebe02210a842afbc22b7082ba0df624c199eb'
  is: 11
  at: 18668880
  says: its last transaction is in block 18,668,880, of 28 November 2023
  for:
  - what
- id: token
  call: '0xe9c6e84b791d262f2d517d99a8697b9f1d970ecc'
  fn: token()(address)
  is: '0xC23fa49b581fFF9a3ea7E49D0504B06D07C6FF2a'
  says: the token the bridge credits
  for:
  - what
- id: name
  call: '0xc23fa49b581fff9a3ea7e49d0504b06d07c6ff2a'
  fn: name()(string)
  is: Crazy Rich Coin
  says: the token's name is Crazy Rich Coin
  for:
  - what
- id: open
  call: '0xe9c6e84b791d262f2d517d99a8697b9f1d970ecc'
  data: '0x731133e9000000000000000000000000f141a8bcc07df237ae96d8d7ab5e63fd4372179a00000000000000000000000000000000000000000000000000000000000003e8000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000041c357d799809b31724b10b57ec2763f531f8a0047d0c274d0cc630c9c00a771c62ff1e549a0723eff58751a9844d30a1380e2abccd2a48bce13732250ca391c391c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x7d6ebe02210a842afbc22b7082ba0df624c199eb'
  is: 0x
  says: at the block, a mint signed by the user it credits passes when the admin sends it
  for:
  - action
  - what
- id: wrong
  call: '0xe9c6e84b791d262f2d517d99a8697b9f1d970ecc'
  data: '0x731133e9000000000000000000000000d28c56bc61d323a644bc30c3b595d3a9d11f5e0800000000000000000000000000000000000000000000000000000000000003e8000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000041c357d799809b31724b10b57ec2763f531f8a0047d0c274d0cc630c9c00a771c62ff1e549a0723eff58751a9844d30a1380e2abccd2a48bce13732250ca391c391c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x7d6ebe02210a842afbc22b7082ba0df624c199eb'
  reverts_with: wrong signature
  says: at the block, a mint whose signature recovers to another address reverts
  for:
  - what
- id: open-user
  call: '0xe9c6e84b791d262f2d517d99a8697b9f1d970ecc'
  data: '0x731133e9000000000000000000000000f141a8bcc07df237ae96d8d7ab5e63fd4372179a00000000000000000000000000000000000000000000000000000000000003e8000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000041c357d799809b31724b10b57ec2763f531f8a0047d0c274d0cc630c9c00a771c62ff1e549a0723eff58751a9844d30a1380e2abccd2a48bce13732250ca391c391c00000000000000000000000000000000000000000000000000000000000000'
  from: '0xf141a8bcc07df237ae96d8d7ab5e63fd4372179a'
  reverts_with: only admin
  says: at the block, the same signed mint is refused when the user sends it
  for:
  - notes
- id: tx
  tx: '0x12f674dc236eb997bc38f00f787fa15846707a176b53955bffab0ae0dd95abcd'
  to: '0xe9c6e84b791d262f2d517d99a8697b9f1d970ecc'
  ok: true
  says: a mint the admin sent in February 2022 succeeded
  for:
  - evidence-2
- id: real-admin
  call: '0xe9c6e84b791d262f2d517d99a8697b9f1d970ecc'
  data: '0x731133e9000000000000000000000000d28c56bc61d323a644bc30c3b595d3a9d11f5e0800000000000000000000000000000000000000000328d6f70d9379aa5258000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000080000000000000000000000000000000000000000000000000000000000000004127b2b1b64735b1b2c04f04ce38b065fd73824fcf195acf675d8897527d210c6c5c810fe77effed46865e32d9c921a7ac8d380d1ea7db504cdb6366f46bded6921b00000000000000000000000000000000000000000000000000000000000000'
  at: 14288996
  from: '0x7d6ebe02210a842afbc22b7082ba0df624c199eb'
  is: 0x
  says: one block earlier, that mint passes when the admin sends it
  for:
  - evidence-2
- id: user-refused
  call: '0xe9c6e84b791d262f2d517d99a8697b9f1d970ecc'
  data: '0x731133e9000000000000000000000000d28c56bc61d323a644bc30c3b595d3a9d11f5e0800000000000000000000000000000000000000000328d6f70d9379aa5258000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000080000000000000000000000000000000000000000000000000000000000000004127b2b1b64735b1b2c04f04ce38b065fd73824fcf195acf675d8897527d210c6c5c810fe77effed46865e32d9c921a7ac8d380d1ea7db504cdb6366f46bded6921b00000000000000000000000000000000000000000000000000000000000000'
  at: 14288996
  from: '0xd28c56bc61d323a644bc30c3b595d3a9d11f5e08'
  reverts_with: only admin
  says: one block earlier, the same mint is refused when the user itself sends it
  for:
  - evidence-2
  - justification
  - what
- id: before
  call: '0xe9c6e84b791d262f2d517d99a8697b9f1d970ecc'
  fn: accounts(address)(uint256)
  args:
  - '0xd28c56bc61d323a644bc30c3b595d3a9d11f5e08'
  at: 14288996
  is: '0'
  says: the user had no credit before that mint
  for:
  - evidence-2
- id: after
  call: '0xe9c6e84b791d262f2d517d99a8697b9f1d970ecc'
  fn: accounts(address)(uint256)
  args:
  - '0xd28c56bc61d323a644bc30c3b595d3a9d11f5e08'
  at: 14288997
  is: '977827206000000000000000000'
  says: the user had the credit after it
  for:
  - evidence-2
- id: credited
  call: '0xe9c6e84b791d262f2d517d99a8697b9f1d970ecc'
  fn: accounts(address)(uint256)
  args:
  - '0xd28c56bc61d323a644bc30c3b595d3a9d11f5e08'
  is: '977827206000000000000000000'
  says: the user's credit is still whole at the block
  for:
  - evidence-3
  - whose
- id: held
  call: '0xc23fa49b581fff9a3ea7e49d0504b06d07c6ff2a'
  fn: balanceOf(address)(uint256)
  args:
  - '0xe9c6e84b791d262f2d517d99a8697b9f1d970ecc'
  is: '1041459835685151233180714675'
  says: the bridge holds about 1,041 million tokens
  for:
  - whose
- id: reserve0
  call: '0xe9c6e84b791d262f2d517d99a8697b9f1d970ecc'
  fn: _reserves(uint256)(address)
  args:
  - '0'
  is: '0xCcC6ebB269575beC54817f7A1E5Ed0bcA49Ad0A9'
  says: the first reserve
  for:
  - notes
- id: allowance
  call: '0xc23fa49b581fff9a3ea7e49d0504b06d07c6ff2a'
  fn: allowance(address,address)(uint256)
  args:
  - '0xccc6ebb269575bec54817f7a1e5ed0bca49ad0a9'
  - '0xe9c6e84b791d262f2d517d99a8697b9f1d970ecc'
  is: '0'
  says: the first reserve has given the bridge no allowance
  for:
  - notes
- id: reserve0-held
  call: '0xc23fa49b581fff9a3ea7e49d0504b06d07c6ff2a'
  fn: balanceOf(address)(uint256)
  args:
  - '0xccc6ebb269575bec54817f7a1e5ed0bca49ad0a9'
  is: '608954574439184569407926023'
  says: the first reserve holds about 609 million tokens, less than that user's credit
  for:
  - notes
- id: sweep-now
  call: '0xe9c6e84b791d262f2d517d99a8697b9f1d970ecc'
  data: '0x69b372f1'
  from: '0x7d6ebe02210a842afbc22b7082ba0df624c199eb'
  is: 0x
  says: at the block, the admin's call that takes the tokens out passes
  for:
  - notes
- id: withdraw-now
  call: '0xe9c6e84b791d262f2d517d99a8697b9f1d970ecc'
  data: '0x3ccfd60b'
  from: '0xd28c56bc61d323a644bc30c3b595d3a9d11f5e08'
  reverts: true
  says: at the block, that user's withdraw reverts
  for:
  - evidence-3
- id: mint-pay
  source: '0xe9c6e84b791d262f2d517d99a8697b9f1d970ecc'
  file: BridgeEth.sol
  line: 150
  has: accounts[to] += amount;
  says: mint credits only the user's account and pays the admin nothing
  for:
  - what
  - justification
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-e9c6e84b, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: refuted
  note: 'disagree: evidence-3: ''withdraw pays a credit out on the user''s own call'' does not hold for the only
    credit the card shows: that user''s withdraw reverts at the block and reverted when the credit was written.
    Say that withdraw asks for no signature but pays only when the payer it picks can, and that it reverts for this
    credit at the block, with the check in the bullet''s own list. (the card was edited after this answer)'
- who: reader-204, the reader who settled the row (also its author)
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: BridgeEth for Crazy Rich Coin: the user signs, only the admin sends mint, which recovers the signature
    and credits the user. A user whose account takes real code gets no new credit. PQ-16, INFORMATIONAL, liveness
    (the admin can credit another account of the user or pay by hand, and credits need no signature to withdraw),
    unfixed: no-vouch (15:00 interim); the census said third-party. The admin has sent nothing since November 2023.
    The refuter objected that withdraw reverts today for the one credit shown, for want of tokens at the payer;
    the reader corrected that Evidence bullet.'
- who: "reader-204"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks and header facts re-ran ok, no duplicate. BridgeEth for Crazy Rich Coin: the user signs, only the admin sends mint, which recovers the signature and credits the user. A user whose account takes"
  claims: "703cc1919691db62bc962a501adc6222dd93547919a90dce5a55e52d424050ed"
- who: "skylenet:T-01a2a52c-a1bd-7563-8811-43806ff936e6, DeepSeek"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the admin sends mint; mint credits only the user and pays the admin nothing, so the admin is a set party that earns nothing and no-vouch stays under the owner's 12-23 sender ruling"
  claims: "1e25fa2524173b523d87d3a8e2d6b94a61d94e3e9e08e58d048291cd0a79e665"
related: []
---

## What happens

This bridge credits Crazy Rich Coin to a user through mint, which the admin sends with that user's signature. A user whose account takes real code cannot vouch in the admin's call, so mint reverts. The admin is a set party who earns nothing by mint; the path is open, though idle since 2023.

## Evidence

- [mint](https://etherscan.io/address/0xe9c6e84b791d262f2d517d99a8697b9f1d970ecc#code) accepts the admin as its sender and reverts unless the signature recovers to the user it credits.
- [A 2022 mint](https://etherscan.io/tx/0x12f674dc236eb997bc38f00f787fa15846707a176b53955bffab0ae0dd95abcd) credited a user on its signature; the same call sent by that user is refused.
- [withdraw](https://etherscan.io/address/0xe9c6e84b791d262f2d517d99a8697b9f1d970ecc#code) asks for no signature, but pays only if the payer it picks can pay; for the 2022 credit it reverts today.

## Reviewer notes

### Mechanism

mint (138-160) requires msg.sender == admin (144), hashes (to, amount, nonce), recovers the signer with ecrecover (180) and requires it to equal `to` (146). It then adds the amount to accounts[to] (150), the one place a credit is written; withdraw (120-136) pays the caller's credit and needs no signature. The user signs, the admin sends, and the user goes without the credit when the check fails. The admin is a set party that earns nothing by mint (check mint-pay): mint credits only the user and pays the admin nothing, so the admin loses nothing if the check fails and no-vouch stays under the owner's sender ruling.

State: the admin is an account without code, and a mint signed by a fresh test key passes at the block when the admin sends it, so nothing closes the path. The admin's last transaction is in block 18,668,880 (2023-11-28).

The contract holds about 1,041 million Crazy Rich Coin, which the value field does not price. The user of the 2022 mint still has its whole credit of about 978 million. Its withdraw reverts at the block, for a reason other than signatures: withdraw picks the payer by free room under 2 billion tokens (76), not by balance, so this amount falls to the first reserve, which holds less than that and has given the bridge no allowance (129). The admin can repair it: take the tokens out and return about 1,000 million, so that the bridge itself pays.

Impact is liveness: the admin can take the tokens out with emergencyWithdrawTokens (206-211) and pay a user by hand.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a direct call by the user: mint sent by the user reverts with 'only admin', and no other function adds a credit (lines 60-160).
- Ruled out: an ERC-1271 path for users with code: recoverSigner calls ecrecover and nothing else (lines 169-181).
- Ruled out: a stored signer key: the recovered address is compared with the user named in the call, not with a key the bridge trusts (line 146).
- Ruled out: credits already given: withdraw checks no signature, so real code at the user does not add a refusal there (lines 120-136).
- Ruled out: a fixed gas amount: ecrecover is the plain Solidity call, which forwards the gas left (line 180).
- Ruled out: a mint the admin could redirect: the amount is credited to the signer itself, so another account needs its own signature (lines 145-150).

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: #4936: re-judged under the owner's sender ruling: the admin sends mint and earns nothing; stays no-vouch.
