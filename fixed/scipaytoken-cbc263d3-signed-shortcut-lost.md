---
id: scipaytoken-cbc263d3-signed-shortcut-lost
format: 2
title: SCIPAY holders whose accounts take real code lose relayed transfers
status: confirmed
severity: INFORMATIONAL
justification: 'Breaks only for a holder with real code; the relayer is paid tokens for its gas, so the relayer calls that wallet first.'
category: migration-notice
pattern: PQ-19
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xcbc263d3edaf14d9832cf1212507ce6bb9c63c9f'
  name: ScipayToken
  code: verified
  code_url: https://etherscan.io/address/0xcbc263d3edaf14d9832cf1212507ce6bb9c63c9f#code
  copies: 1
  upgradeable: 'no'
  admin: '0x6450a174adea89653a45558e8ed07f4bc7045ce7'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders to transfer directly once transfers are unpaused, or to finish relayed transfers before their
  account takes real code.
evidence_level: source
checks:
- id: recover
  source: '0xcbc263d3edaf14d9832cf1212507ce6bb9c63c9f'
  file: ERC20.sol
  line: 58
  has: msgSender = ECRecovery.recover(hash, sig);
  says: performFeelessTransaction recovers the signer of the signed call with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: sender-match
  source: '0xcbc263d3edaf14d9832cf1212507ce6bb9c63c9f'
  file: ERC20.sol
  line: 59
  has: require(msgSender == sender, 'sender error');
  says: the recovered address must equal the sender named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: feeless-transfer
  source: '0xcbc263d3edaf14d9832cf1212507ce6bb9c63c9f'
  file: ERC20.sol
  lines:
  - 121
  - 122
  has: _transfer(msgSender, to, value);
  says: transferFeeless moves the signer's tokens
  for:
  - what
- id: self-call
  source: '0xcbc263d3edaf14d9832cf1212507ce6bb9c63c9f'
  file: ERC20.sol
  line: 61
  has: (bool success,) = target.call.value(msg.value)(data);
  says: the contract calls itself with the signed data while msgSender holds the signer
  for:
  - what
- id: target-self
  source: '0xcbc263d3edaf14d9832cf1212507ce6bb9c63c9f'
  file: ERC20.sol
  line: 51
  has: require(address(this) == target, 'target wrong');
  says: the call target must be this token itself
  for:
  - what
- id: fee
  source: '0xcbc263d3edaf14d9832cf1212507ce6bb9c63c9f'
  file: ERC20.sol
  lines:
  - 69
  - 73
  has: _balances[msg.sender] = _balances[msg.sender].add(value);
  says: the caller is paid a fee taken from the signer's token balance
  for:
  - notes
- id: transfer
  source: '0xcbc263d3edaf14d9832cf1212507ce6bb9c63c9f'
  file: ERC20.sol
  lines:
  - 131
  - 132
  has: _transfer(msg.sender, to, value);
  says: transfer moves the caller's own tokens without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: pause-guard
  source: '0xcbc263d3edaf14d9832cf1212507ce6bb9c63c9f'
  file: ERC20.sol
  line: 205
  has: require(pause == false && stop == false, 'transfers paused or stopped');
  says: transfer and the relayed self-call revert while pause is true
  for:
  - action
  - evidence-2
  - justification
  - what
- id: paused
  call: '0xcbc263d3edaf14d9832cf1212507ce6bb9c63c9f'
  fn: pause()(bool)
  is: true
  says: transfers are paused at the block
  for:
  - evidence-2
  - justification
  - what
- id: stopped
  call: '0xcbc263d3edaf14d9832cf1212507ce6bb9c63c9f'
  fn: stop()(bool)
  is: false
  says: the stop flag is false at the block
  for:
  - notes
- id: owner
  call: '0xcbc263d3edaf14d9832cf1212507ce6bb9c63c9f'
  fn: owner()(address)
  is: '0x6450a174adea89653a45558e8ed07f4bc7045ce7'
  says: the owner at the block
  for:
  - evidence-2
  - what
- id: owner-code
  code: '0x6450a174adea89653a45558e8ed07f4bc7045ce7'
  is: contract
  bytes: 9021
  says: the owner is a contract, not a plain key account
  for:
  - evidence-3
  - what
- id: owner-owners
  call: '0x6450a174adea89653a45558e8ed07f4bc7045ce7'
  fn: getOwners()(address[])
  is:
  - '0x8ed776fc9af8ace220efae19cb5aea931c3aef01'
  - '0x43121573754ee10d09e2b187e16059f7bf7c4a81'
  - '0xce3560757e9af898a046def2db5a60475633f453'
  - '0xfcba7c5bff9a37edfd51ce111ed3cad950ea36f3'
  - '0x427687918bbe5b98e6f86cb903a5dfc79701cb9e'
  says: the owner contract has five owner accounts
  for:
  - evidence-3
  - what
- id: owner-required
  call: '0x6450a174adea89653a45558e8ed07f4bc7045ce7'
  fn: required()(uint256)
  is: 3
  says: the owner contract requires three confirmations
  for:
  - evidence-3
  - what
- id: owner-txcount
  call: '0x6450a174adea89653a45558e8ed07f4bc7045ce7'
  fn: transactionCount()(uint256)
  is: 22
  says: the owner multisig has submitted 22 transactions
  for:
  - notes
- id: unpause-owner
  call: '0xcbc263d3edaf14d9832cf1212507ce6bb9c63c9f'
  fn: setPauseTransfers(bool)()
  args:
  - false
  from: '0x6450a174adea89653a45558e8ed07f4bc7045ce7'
  is: 0x
  says: setPauseTransfers(false) from the owner succeeds at the block
  for:
  - action
  - evidence-2
  - evidence-3
  - justification
  - what
- id: unpause-stranger
  call: '0xcbc263d3edaf14d9832cf1212507ce6bb9c63c9f'
  fn: setPauseTransfers(bool)()
  args:
  - false
  from: '0x0000000000000000000000000000000000000001'
  reverts_with: Must be owner
  says: a caller other than the owner cannot change the pause
  for:
  - notes
- id: signed-path
  call: '0xcbc263d3edaf14d9832cf1212507ce6bb9c63c9f'
  fn: performFeelessTransaction(address,address,bytes,uint256,bytes)()
  args:
  - '0xf39fd6e51aad88f6f4ce6ab8827279cfffb92266'
  - '0xcbc263d3edaf14d9832cf1212507ce6bb9c63c9f'
  - '0x0a194a690000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000'
  - 1
  - '0xf2fcb884c56576522a01e51e049ed4a82c5e79759dae6733e3740df4a98663692692bed11715f40d6859d0bb496f917e485073ccd974052a1eb4f78a56ce65121b'
  from: '0x0000000000000000000000000000000000000002'
  override:
    '0xcbc263d3edaf14d9832cf1212507ce6bb9c63c9f':
      stateDiff:
        '0x000000000000000000000000000000000000000000000000000000000000000c': '0x0000000000000000000000000000000000000000000000000000000000000000'
        '0xa3c1274aadd82e4d12c8004c33fb244ca686dad4fcc8957fc5668588c11d9502': '0x00000000000000000000000000000000000000000000d3c21bcecceda1000000'
  is: 0x
  says: a relayer call with a valid signature moves the signer's tokens once unpaused
  for:
  - what
- id: ecrecover
  source: '0xcbc263d3edaf14d9832cf1212507ce6bb9c63c9f'
  file: ECRecovery.sol
  line: 55
  has: return ecrecover(hash, v, r, s);
  says: the recovery calls the ecrecover precompile
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xcbc263d3edaf14d9832cf1212507ce6bb9c63c9f'
  has: 1626ba7e
  absent: true
  says: the code has no ERC-1271 signature check
  for:
  - notes
- id: ecrecover-gas
  bytecode: '0xcbc263d3edaf14d9832cf1212507ce6bb9c63c9f'
  has: '0x6020604051602081039080840390855afa158015'
  says: the one ecrecover call site forwards all gas, no fixed amount
  for:
  - notes
- id: token-code
  code: '0xcbc263d3edaf14d9832cf1212507ce6bb9c63c9f'
  is: contract
  bytes: 21029
  says: this address holds the 21,029-byte token code
  for:
  - notes
- id: total-supply
  call: '0xcbc263d3edaf14d9832cf1212507ce6bb9c63c9f'
  fn: totalSupply()(uint256)
  is: 4999412087322941000000000
  says: the token has a total supply at the block
  for:
  - notes
- id: holder-balance
  call: '0xcbc263d3edaf14d9832cf1212507ce6bb9c63c9f'
  fn: balanceOf(address)(uint256)
  args:
  - '0x80030babc92ae701071b6bf660dc0e8f67081f7a'
  is: 4000000150000000000000000
  says: one holder has a token balance at the block
  for:
  - notes
- id: eth-balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xcbc263d3edaf14d9832cf1212507ce6bb9c63c9f'
  is: 0
  says: the token contract holds no ETH at the block
  for:
  - notes
- id: self-balance
  call: '0xcbc263d3edaf14d9832cf1212507ce6bb9c63c9f'
  fn: balanceOf(address)(uint256)
  args:
  - '0xcbc263d3edaf14d9832cf1212507ce6bb9c63c9f'
  is: 0
  says: the token contract holds none of its own token
  for:
  - notes
- id: balance-zero
  call: '0xcbc263d3edaf14d9832cf1212507ce6bb9c63c9f'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: 0
  says: address zero holds no tokens
  for:
  - notes
- id: "pays"
  source: "0xcbc263d3edaf14d9832cf1212507ce6bb9c63c9f"
  file: "ERC20.sol"
  line: 73
  has: "_balances[msg.sender] = _balances[msg.sender].add(value);"
  says: "the charge goes to the account that sends the call"
  for:
  - what
  - justification
- id: "rate"
  call: "0xcbc263d3edaf14d9832cf1212507ce6bb9c63c9f"
  fn: "gasForTransfer()(uint256)"
  is: 200000
  says: "the charge covers 200,000 gas at the block"
  for:
  - what
  - justification
- id: "amended-text"
  ref: "https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md"
  says: "the amended EIP-8151 recovers an account with real code when its own code vouched earlier in the transaction"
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
- who: r-cbc263d3, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-179, the reader who settled the row
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: SCIPAY token (verified source, 21,029 bytes, not a proxy, no upgrade; owner 3-of-5 multisig 0x6450a174):
    performFeelessTransaction (ERC20.sol 50-67) requires target == this token, builds an EIP-191 hash, recovers
    the signer with ECRecovery.recover (ecrecover, all gas) and requires it to equal the sender argument, then self-calls
    transferFeeless which moves the signer''s tokens and charges a fee. The relayer sends the call and the token''s
    only call is to itself, so the signer''s code cannot run first to vouch (unfixed: no-vouch); direct transfer
    moves msg.sender''s own tokens once transfers are unpaused. Transfers are paused at the block (pause true, stop
    false); the owner is a live 3-of-5 multisig and setPauseTransfers(false) from it succeeds. No ERC-1271 selector.
    PQ-19 INFORMATIONAL, impact liveness, confirmed (source). Total supply ~4.999e24, one holder holds ~4e24; the
    contract holds no ETH and none of its own token. Refuter agreed with no objection; no correction.'
- who: "reader-179"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks hold at block 26,438,999: performFeelessTransaction recovers the signer and requires it to equal sender, target is the token itself, and direct transfer stays open once the owner unpauses."
  claims: "294ae3c120f07a628692327b34e8d0058bf1ec6ce1130391d48cfc42e7f60903"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the relayer sends the call and is paid tokens for its gas, so it calls the holder's wallet first."
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks pass. The relayer sends the call and is paid tokens for its gas, so by the sender ruling it can call the holder's wallet first: covered."
  claims: "406fd6e78f75d5eb38c09153b23dbdee41fad32418f2d40d0e386dc270b78305"
- who: "skylenet:T-01a2ad45-a70a-7664-bae8-1419c94e2142, GLM"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: fee shows the caller is paid from the signer's balance for relaying the signed call, so the sender is paid and loses by a failure: covered"
  claims: "406fd6e78f75d5eb38c09153b23dbdee41fad32418f2d40d0e386dc270b78305"
related: []
---

## What happens

A relayer submits a holder's signed token call. Direct transfers stay open once the owner unpauses them. The relayer sends the call and is paid tokens for its gas, so it loses if the signature fails and can call the holder's wallet first, which vouches.

## Evidence

- [performFeelessTransaction](https://etherscan.io/address/0xcbc263d3edaf14d9832cf1212507ce6bb9c63c9f#code) recovers the signer with ECDSA and requires it to equal the sender argument.
- [transfer](https://etherscan.io/address/0xcbc263d3edaf14d9832cf1212507ce6bb9c63c9f#code) moves the caller's own tokens without a signature; transfers are paused at the block and the owner can unpause.
- [The owner](https://etherscan.io/address/0x6450a174adea89653a45558e8ed07f4bc7045ce7#code) is a 3-of-5 multisig; setPauseTransfers(false) from it succeeds at the block.

## Reviewer notes

### Mechanism

performFeelessTransaction (ERC20.sol 50-67) requires target == address(this) (line 51), rejects a signature bytes value already recorded (line 52), builds the EIP-191 signed-message hash of target, data and nonce (lines 55-57), recovers the signer with ECRecovery.recover (line 58; ecrecover at ECRecovery.sol line 55) into msgSender, and requires msgSender == sender (line 59). It then calls itself with data while msgSender holds the signer (line 61); the signed call transferFeeless(to, value, token) (lines 121-122) moves msgSender's tokens, and chargeFeeInTokens (lines 69-73) subtracts gasForTransfer * tx.gasprice * ethRate from sender and credits msg.sender. Direct transfer (lines 131-132) moves msg.sender's tokens, and _transfer requires pause == false && stop == false (line 205). At the block pause is true (storage slot 12 = 1), stop is false, the owner is the 3-of-5 multisig 0x6450a174adea89653a45558e8ed07f4bc7045ce7 (9,021 bytes; five owners, required 3, transactionCount 22), and setPauseTransfers(false) from the owner address succeeds. The relayer sends the call and is paid tokens for its gas, so it loses by a failure and can call the holder's wallet first, whose code vouches.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: the code has no ERC-1271 selector (1626ba7e absent) and recover only calls ecrecover.
- Ruled out: a fixed gas amount for the recovery: the one ecrecover call site forwards all gas (GAS then STATICCALL), so no fixed-gas fault.
- Ruled out: a closed path: transfers are paused at the block, but setPauseTransfers is onlyOwner and a call from the owner address succeeds; the owner is a live 3-of-5 multisig with five owners and 22 submitted transactions.
- Ruled out: the signed call reaching the signer's account: target must equal this token (line 51), so the self-call only calls the token itself and the signer's code cannot run first.
- Ruled out: a zero recovered address passing the match: sender = address(0) has zero balance, and chargeFeeInTokens subtracts gasForTransfer * tx.gasprice * ethRate from the sender's balance (lines 69-73), which reverts for address(0) on a mainnet transaction with nonzero gasprice.
- Ruled out: a copy or an unused implementation: this address holds the 21,029-byte verified token code itself and is not a proxy; the token has a total supply and holders with balances, while this address holds no ETH and none of its own token.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: #5010: re-judged by the owner's rulings of 2026-12-23 and moved to fixed/.
