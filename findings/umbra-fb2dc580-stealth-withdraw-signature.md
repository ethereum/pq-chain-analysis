---
id: umbra-fb2dc580-stealth-withdraw-signature
format: 2
title: 'Umbra: escrowed stealth payments are released by an ECDSA signature alone'
status: confirmed
severity: HIGH
justification: A quantum computer can release users' escrowed tokens with a forged signature, and the contract cannot change.
category: quantum-exposure
pattern: PQ-1
study:
as_of: 2026-11-18
block: 26438999
contract:
  address: "0xfb2dc580eed955b528407b4d36ffafe3da685401"
  name: "Umbra"
  project: scopelift
  label:
  code: verified
  code_url: https://etherscan.io/address/0xfb2dc580eed955b528407b4d36ffafe3da685401#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x5777aa6f437399af6cef2fce0be8d4b4ed7c7232"
value:
  usd: 5522
  whose: users
  basis: held
activity:
  txs_90d: 364
  last:
impact: funds-loss
action: Ask recipients with pending token payments to withdraw them; the contract cannot change, and a withdrawn payment is safe.
evidence_level: onchain
checks:
- id: escrow
  source: '0xfb2dc580eed955b528407b4d36ffafe3da685401'
  file: Umbra.sol
  lines: [139, 141]
  has: tokenPayments[_receiver][_tokenAddr] = _amount;
  says: sendToken credits the payment to the stealth address and keeps the tokens in the contract
  for: [what, justification, notes]
- id: announcement
  source: '0xfb2dc580eed955b528407b4d36ffafe3da685401'
  file: Umbra.sol
  line: 142
  has: emit Announcement(_receiver, _amount, _tokenAddr, _pkx, _ciphertext);
  says: each payment publishes the supplied key coordinate and ciphertext
  for: [what, evidence-2, notes]
- id: registry-keys
  source: '0x31fe56609c65cd0c510e7125f051d440424d38f3'
  file: StealthKeyRegistry.sol
  line: 145
  has: emit StealthKeyChanged(_registrant, _spendingPubKeyPrefix, _spendingPubKey, _viewingPubKeyPrefix, _viewingPubKey);
  says: Umbra's key registry publishes registered spending and viewing public keys
  for: [what, evidence-2, notes]
- id: derivation
  ref: https://github.com/ScopeLift/umbra-protocol/blob/8def54a0df702f9b45ca7c33b4a38cef934ed95e/umbra-js/src/classes/KeyPair.ts#L121-L176
  says: the stealth key is the spending key times a random number, which is encrypted with a shared secret of the ephemeral and viewing keys
  for: [what, notes]
- id: on-behalf
  source: '0xfb2dc580eed955b528407b4d36ffafe3da685401'
  file: Umbra.sol
  line: 187
  has: function withdrawTokenOnBehalf(
  says: anyone can submit a withdrawal for a stealth address with its signature
  for: [what, evidence-1]
- id: ecrecover
  source: '0xfb2dc580eed955b528407b4d36ffafe3da685401'
  file: Umbra.sol
  lines: [320, 321]
  has: 'address _recoveredAddress = ecrecover(_digest, _v, _r, _s); require(_recoveredAddress != address(0) && _recoveredAddress == _stealthAddr, "Umbra: Invalid Signature");'
  says: the withdrawal is released when ecrecover returns the stealth address
  for: [what, evidence-1, justification]
- id: no-1271
  bytecode: '0xfb2dc580eed955b528407b4d36ffafe3da685401'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for: [evidence-1, notes]
- id: acceptor
  source: '0xfb2dc580eed955b528407b4d36ffafe3da685401'
  file: Umbra.sol
  line: 269
  has: SafeERC20.safeTransfer(IERC20(_tokenAddr), _acceptor, _withdrawalAmount);
  says: the whole payment, less any sponsor fee it signs for, goes to the acceptor the signature names
  for: [what, justification]
- id: pending
  call: '0xfb2dc580eed955b528407b4d36ffafe3da685401'
  fn: tokenPayments(address,address)(uint256)
  args: ['0xa5951203cb9baeb8ab600ac2087e49af5b3602b8', '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48']
  is: 1000000
  says: a stealth address still has 1 USDC waiting in the contract
  for: [evidence-3, notes]
- id: pending-never-sent
  nonce: '0xa5951203cb9baeb8ab600ac2087e49af5b3602b8'
  is: 0
  says: that stealth address has never sent a transaction
  for: [evidence-3, notes]
- id: pending-announced
  logs: '0xfb2dc580eed955b528407b4d36ffafe3da685401'
  topic: '0x29877766fa2bfe3b90008d6d92f965eca91cbc5757ed775740e460799fb92219'
  topics: ['0x000000000000000000000000a5951203cb9baeb8ab600ac2087e49af5b3602b8']
  from: 26178659
  to: 26178659
  count: 1
  has: 210f6251e03612786be0a1dac0363207368eb24d4ee3077242bf4687bf83bdee
  says: its payment was announced with the sender's ephemeral key in block 26,178,659
  for: [evidence-3, notes]
- id: owner-toll-only
  source: '0xfb2dc580eed955b528407b4d36ffafe3da685401'
  file: Umbra.sol
  lines: [67, 85]
  has: 'function setTollReceiver(address payable _newTollReceiver) external onlyOwner {'
  says: the owner's functions set only the toll, its collector and its receiver
  for: [justification, action, notes]
- id: no-upgrade
  selector: '0xfb2dc580eed955b528407b4d36ffafe3da685401'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgrade function
  for: [justification, action]
- id: direct-withdraw
  source: '0xfb2dc580eed955b528407b4d36ffafe3da685401'
  file: Umbra.sol
  line: 155
  has: 'function withdrawToken(address _acceptor, address _tokenAddr) external {'
  says: a recipient can withdraw its payment itself
  for: [action]
- id: project
  source: '0xfb2dc580eed955b528407b4d36ffafe3da685401'
  file: Umbra.sol
  line: 102
  has: https://github.com/ScopeLift/umbra-protocol
  says: the verified source points to ScopeLift's repository
  for: [notes, project]
sources:
- who: "CPerezz:01a257f1"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a25ad7-b947-72e8-b301-3725f781c131, OpenAI GPT"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Umbra.sol:187-209,251-269,320-321 permits ECDSA-authorized escrow release; the pinned client source supports the qualified stealth-key derivation claim."
  claims: "d761bedc708fe915a44e615eb026d99008962f059b1ccc60da4deecc465c00d6"
- who: "qu0b:coord-20261209, DeepSeek"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Confirmed card, every part backed: sendToken credits the stealth address and keeps the tokens (139-142), withdrawTokenOnBehalf releases them when ecrecover returns that address (320-321), the acceptor is paid (269), the code carries no ERC-1271 selector, the owner sets only the toll (67-85), there is no upgrade selector, and a pending payment of 1 USDC sits at a stealth address that never sent a transaction. The contract cannot change and the path closes only by withdrawing, which is the rubric's HIGH row for users' own funds in a contract that cannot change."
  claims: "67ce26a0cce1148f1b5f4427aed5b7326e792d2ac6ebca9b0e6441d97ce7fa55"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check passes; the source check at Umbra.sol line 102 names ScopeLift's repository and now backs contract.project."
  claims: "81166d074818860759ba8d4bcd340f693380b65d9b2b77e36622cbd04affbe21"
related:
- umbra-fb2dc580-sender-gas-limits
---

## What happens

Umbra holds tokens for stealth addresses and accepts their ECDSA signatures to withdraw. For payments derived from published recipient keys with Umbra's client, a quantum computer can derive the stealth key and take the payment even if that address never signed.

## Evidence

- [withdrawTokenOnBehalf](https://etherscan.io/address/0xfb2dc580eed955b528407b4d36ffafe3da685401#code) authorizes a withdrawal when ecrecover returns the stealth address; balance and fee checks also apply.
- Each [announcement](https://etherscan.io/address/0xfb2dc580eed955b528407b4d36ffafe3da685401#events) includes a supplied key and ciphertext; the [registry](https://etherscan.io/address/0x31fe56609c65cd0c510e7125f051d440424d38f3#code) publishes registered recipient keys.
- [0xa595…02b8](https://etherscan.io/address/0xa5951203cb9baeb8ab600ac2087e49af5b3602b8) has 1 USDC waiting and has never sent a transaction.

## Reviewer notes

### Mechanism

sendToken (Umbra.sol:131) credits tokenPayments[stealth][token] (line 141), keeps the tokens and emits Announcement with the ephemeral key's x-coordinate and the ciphertext (line 142). In umbra-js the stealth public key is the recipient's spending key times a random number, and the number is encrypted with an ECDH secret of the ephemeral and viewing keys; the registry (0x31fe…38f3, line 145) publishes both recipient keys. A quantum computer recovers the viewing or ephemeral private key, decrypts the number, recovers the spending private key and multiplies: the stealth private key, even for an address with no public key on chain. withdrawTokenOnBehalf (line 187) then pays the payment to the acceptor it signs for (lines 320-321, 269). No ERC-1271 selector. A recipient who moves the stealth address to a post-quantum account does not close this path; withdrawing the payment does.

### Checks

- Block 26,438,999: not a proxy and no upgrade function; the owner (0x5777…7232) sets only the toll, its collector and its receiver (lines 67-85). Held: four priced tokens, $5,522.
- One pending payment read: 0xa595…02b8, 1 USDC, nonce 0, announced in block 26,178,659. Its relation to registered recipient keys and the escrow's split across stealth addresses were not established; sendToken accepts the supplied address and announcement without checking their derivation.
- The verified source links ScopeLift's repository (line 102), hence the project. Issue #270 read the escrow at block 26,588,000: 4,315.46 USDC, 708.17 USDT, 500.01 DAI.
- Link attempt (2026-12-09, for #852): linking an announcement to a registered recipient key needs the ephemeral scalar, which only the ciphertext holds, and that opens only with the recipient's viewing private key; no chain or source read can establish the link.

### History

- 2026-12-09: found by CPerezz:01a257f1 in #270, proposed HIGH under PQ-1; scaffolded at block 26438999; checked for #852 by parithosh (the derivation link cannot be answered by a check).
- 2026-12-11: confirmed for #1019 by a second reader of another model family: the card stands on its verified facts without the viewing key - the escrow credits a stealth address and keeps the tokens, the withdrawal is released when ecrecover returns that address, the code holds no ERC-1271, and the contract cannot change. Which pending payment used the client's derivation is a scale question no chain read settles, and value and activity never change a rating, so it is recorded here rather than left open.
- 2026-12-12: team name checked for #2024: scopelift kept; its source check (Umbra.sol line 102, ScopeLift's repository) now backs the project.
