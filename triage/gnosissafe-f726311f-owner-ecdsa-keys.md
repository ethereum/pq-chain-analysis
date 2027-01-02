---
id: gnosissafe-f726311f-owner-ecdsa-keys
format: 2
title: "Two forged owner keys can empty this 2-of-3 Safe and steer its vaults"
status: candidate
severity: MEDIUM
justification: "Two forged owner keys move all it holds; its owners can swap in post-quantum signer contracts."
category: quantum-exposure
pattern: PQ-12
study:
as_of: 2026-12-30
block: 26740000
contract:
  address: "0xf726311f85d45a7fecffbc94bd8508a0a39958c6"
  name: "GnosisSafe"
  project: apostro
  label:
  code: verified
  code_url: https://etherscan.io/address/0xf726311f85d45a7fecffbc94bd8508a0a39958c6#code
  proxy_of: "0xd9db270c1b5e3bd161e8c8503c55ceabee709552"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 13540
  whose: mixed
  basis: escrow
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Use swapOwner to replace each ECDSA owner with a post-quantum signer contract that answers isValidSignature(bytes,bytes)."
evidence_level: executed
checks:
- id: exec
  source: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  file: contracts/GnosisSafe.sol
  line: 145
  has: checkSignatures(txHash, txHashData, signatures);
  says: execTransaction checks the owners' signatures before it executes
  for: [what, justification]
- id: execute
  source: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  file: contracts/GnosisSafe.sol
  line: 176
  has: success = execute(to, value, data, operation
  says: then it executes the signed call or delegatecall
  for: [what, justification]
- id: legacy1271
  source: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  file: contracts/GnosisSafe.sol
  line: 285
  has: require(ISignatureValidator(currentOwner).isValidSignature(data, contractSignature) == EIP1271_MAGIC_VALUE,
    "GS024");
  says: a contract signature (v == 0) is checked by the owner's isValidSignature(bytes,bytes)
  for: [action, justification, notes]
- id: magic
  source: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  file: contracts/interfaces/ISignatureValidator.sol
  line: 6
  has: bytes4 internal constant EIP1271_MAGIC_VALUE = 0x20c13b0b;
  says: the magic value is the legacy one of isValidSignature(bytes,bytes)
  for: [action, notes]
- id: approved
  source: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  file: contracts/GnosisSafe.sol
  line: 291
  has: require(msg.sender == currentOwner || approvedHashes[currentOwner][dataHash] != 0, "GS025");
  says: v == 1 accepts an owner that sends the transaction or approved the hash on-chain
  for: [notes]
- id: ethsign
  source: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  file: contracts/GnosisSafe.sol
  line: 295
  has: currentOwner = ecrecover(keccak256(abi.encodePacked(
  says: v > 30 recovers an eth_sign signature with ecrecover
  for: [evidence-1, notes]
- id: ecdsa
  source: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  file: contracts/GnosisSafe.sol
  line: 299
  has: currentOwner = ecrecover(dataHash, v, r, s);
  says: otherwise the owner is recovered with ecrecover from the transaction hash
  for: [what, evidence-1, justification]
- id: member
  source: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  file: contracts/GnosisSafe.sol
  line: 301
  has: require(currentOwner > lastOwner && owners[currentOwner] != address(0) && currentOwner != SENTINEL_OWNERS,
    "GS026");
  says: the recovered or named address only has to be an owner
  for: [what, evidence-1, justification]
- id: sel-legacy
  selector: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  fn: isValidSignature(bytes,bytes)
  says: the singleton's code holds the legacy selector 0x20c13b0b
  for: [action, notes]
- id: sel-final
  selector: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the final ERC-1271 selector 0x1626ba7e is not in the singleton's code
  for: [action, notes]
- id: swap
  source: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  file: contracts/base/OwnerManager.sol
  lines:
  - 94
  - 98
  has: function swapOwner( address prevOwner, address oldOwner, address newOwner ) public authorized {
  says: swapOwner replaces an owner and is authorized only
  for: [action, justification]
- id: selfauth
  source: '0xd9db270c1b5e3bd161e8c8503c55ceabee709552'
  file: contracts/common/SelfAuthorized.sol
  line: 8
  has: require(msg.sender == address(this), "GS031");
  says: authorized means a call from the Safe itself
  for: [action, justification]
- id: threshold
  call: "0xf726311f85d45a7fecffbc94bd8508a0a39958c6"
  fn: "getThreshold()(uint256)"
  is: 2
  says: "two owner approvals run a transaction"
  for: [what, evidence-2, justification, action, notes]
- id: owners
  call: "0xf726311f85d45a7fecffbc94bd8508a0a39958c6"
  fn: "getOwners()(address[])"
  is: ["0x0f01e9688b181b424fdfa0c18301c9aedc6ea454", "0x182a1ecc5df72054ef075227dbfddc282eba58c2", "0x7063d2bb154c640c5fdc81767c2ccd1b96132865"]
  says: "the three owners"
  for: [what, evidence-2, justification, action, notes]
- id: owner-1
  code: "0x0f01e9688b181b424fdfa0c18301c9aedc6ea454"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-2
  code: "0x182a1ecc5df72054ef075227dbfddc282eba58c2"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: owner-3
  code: "0x7063d2bb154c640c5fdc81767c2ccd1b96132865"
  is: empty
  says: "this owner has no code: a plain ECDSA key"
  for: [what, evidence-2, justification, notes]
- id: version
  call: "0xf726311f85d45a7fecffbc94bd8508a0a39958c6"
  fn: "VERSION()(string)"
  is: "1.3.0"
  says: "the Safe runs version 1.3.0"
  for: [notes]
- id: singleton
  storage: "0xf726311f85d45a7fecffbc94bd8508a0a39958c6"
  slot: "0x0"
  is: "0x000000000000000000000000d9db270c1b5e3bd161e8c8503c55ceabee709552"
  says: "slot 0 names the code the Safe runs, whose source is cited"
  for: [proxy_of, upgradeable, evidence-1, notes]
- id: nonce
  call: "0xf726311f85d45a7fecffbc94bd8508a0a39958c6"
  fn: "nonce()(uint256)"
  is: 511
  says: "the Safe has run 511 transactions, so its owners act"
  for: [action, notes]
- id: no-modules
  call: "0xf726311f85d45a7fecffbc94bd8508a0a39958c6"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 50]
  is: [[], "0x0000000000000000000000000000000000000001"]
  says: "no module is enabled: nothing runs without the owners"
  for: [what, action, notes]
- id: no-guard
  storage: "0xf726311f85d45a7fecffbc94bd8508a0a39958c6"
  slot: "0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8"
  is: 0
  says: "no transaction guard is set"
  for: [what, notes]
- id: holds
  call: "0x214b47c50057efaa7adc1b1c2608c3751cd77d78"
  fn: "balanceOf(address)(uint256)"
  args: ["0xf726311f85d45a7fecffbc94bd8508a0a39958c6"]
  is: 7497858587808227353179
  says: "the Safe holds 7,498 aprUSDC"
  for: [what, whose, notes]
- id: taken
  call: "0xf726311f85d45a7fecffbc94bd8508a0a39958c6"
  data: "0x6a761202000000000000000000000000214b47c50057efaa7adc1b1c2608c3751cd77d780000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000019675b0c4411563625b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000008289d45005212a591dc92fd8e54c68d9e1acf0228e26d8cb37cd951916ae1011bb5cc4575d8788d5cd05f75cb8c2f9c5a27a5fa0bcea69dc32621e9d9a78cef2f01bd47e1ca61a068b55496fbacd93a4798e81708716bcc541458199db01e365cad12aa7bac873d78bd74462e2ca161bd9cd35bb44140600c42761aed8ad9d0a29b41c000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xf726311f85d45a7fecffbc94bd8508a0a39958c6":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x6b6c03202ca0c5ce5f3355faf32a61cc6b9ce1a897a6a51c44ef23b33919c3f1": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "with two test keys set as owners, their signatures send all of the aprUSDC to a stranger"
  for: [what, justification, notes]
- id: refused
  call: "0xf726311f85d45a7fecffbc94bd8508a0a39958c6"
  data: "0x6a761202000000000000000000000000214b47c50057efaa7adc1b1c2608c3751cd77d780000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000019675b0c4411563625b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000008289d45005212a591dc92fd8e54c68d9e1acf0228e26d8cb37cd951916ae1011bb5cc4575d8788d5cd05f75cb8c2f9c5a27a5fa0bcea69dc32621e9d9a78cef2f01bd47e1ca61a068b55496fbacd93a4798e81708716bcc541458199db01e365cad12aa7bac873d78bd74462e2ca161bd9cd35bb44140600c42761aed8ad9d0a29b41c000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "with the real owners the same call is refused"
  for: [notes]
- id: one-short
  call: "0xf726311f85d45a7fecffbc94bd8508a0a39958c6"
  data: "0x6a761202000000000000000000000000214b47c50057efaa7adc1b1c2608c3751cd77d780000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000019675b0c4411563625b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000008289d45005212a591dc92fd8e54c68d9e1acf0228e26d8cb37cd951916ae1011bb5cc4575d8788d5cd05f75cb8c2f9c5a27a5fa0bcea69dc32621e9d9a78cef2f01bd47e1ca61a068b55496fbacd93a4798e81708716bcc541458199db01e365cad12aa7bac873d78bd74462e2ca161bd9cd35bb44140600c42761aed8ad9d0a29b41c000000000000000000000000000000000000000000000000000000000000"
  from: "0x9999999999999999999999999999999999999999"
  override:
    "0xf726311f85d45a7fecffbc94bd8508a0a39958c6":
      stateDiff:
        "0xf777c942d9638e168169ed6af66b3ad72ff4bfc4b40b17add2d654bbbb303500": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts: true
  says: "with one test key fewer among the owners it is refused too"
  for: [evidence-3, notes]
- id: swap-run
  call: "0xf726311f85d45a7fecffbc94bd8508a0a39958c6"
  data: "0xe318b52b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000f01e9688b181b424fdfa0c18301c9aedc6ea454000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0xf726311f85d45a7fecffbc94bd8508a0a39958c6"
  is: "0x"
  says: "the Safe, on its owners' approval, can put a contract in an owner's place"
  for: [justification, action, notes]
- id: swap-stranger
  call: "0xf726311f85d45a7fecffbc94bd8508a0a39958c6"
  data: "0xe318b52b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000f01e9688b181b424fdfa0c18301c9aedc6ea454000000000000000000000000ca11bde05977b3631167028862be2a173976ca11"
  from: "0x9999999999999999999999999999999999999999"
  reverts: true
  says: "nobody else can"
  for: [action, notes]
- id: who-paid
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/051de587b0ab9f9f1426e62d636b087b163929cf/safe-cards/whose/group-b1.md"
  says: "who paid in and took out, and the owners' share of what it holds today"
  for: [notes]
- id: fees-1
  call: "0xed9278c5188f37670b33ef3b00729e38260cd5d5"
  fn: "feeRecipient()(address)"
  is: "0xf726311f85d45a7fecffbc94bd8508a0a39958c6"
  says: "the vault Apostro USDC Frontier pays its fees, in new shares, to this Safe"
  for: [whose, notes]
- id: fees-2
  call: "0x214b47c50057efaa7adc1b1c2608c3751cd77d78"
  fn: "feeRecipient()(address)"
  is: "0xf726311f85d45a7fecffbc94bd8508a0a39958c6"
  says: "the vault Apostro Resolv USDC pays its fees, in new shares, to this Safe"
  for: [whose, notes]
- id: fees-3
  call: "0xff5b00730ba463994fe0dbf574c538da258bc2ca"
  fn: "feeRecipient()(address)"
  is: "0xf726311f85d45a7fecffbc94bd8508a0a39958c6"
  says: "the vault Apostro USDC Core pays its fees, in new shares, to this Safe"
  for: [whose, notes]
- id: fees-only
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/e134c7635e33b124547b3a906d3eeccac6175331/money-owners/apostro-fees.md"
  says: "no deposit into those vaults was ever made for this Safe, so its shares are fees"
  for: [whose, notes]
- id: vault-owner
  call: "0xed9278c5188f37670b33ef3b00729e38260cd5d5"
  fn: "owner()(address)"
  is: "0xf726311f85d45a7fecffbc94bd8508a0a39958c6"
  says: "it also owns that vault"
  for: [project, notes]
- id: vault-name
  call: "0xed9278c5188f37670b33ef3b00729e38260cd5d5"
  fn: "name()(string)"
  is: "Apostro USDC Frontier"
  says: "the vault's name on chain names the team, Apostro"
  for: [project, notes]
- id: redeemable
  call: "0xed9278c5188f37670b33ef3b00729e38260cd5d5"
  fn: "maxRedeem(address)(uint256)"
  args: ["0xf726311f85d45a7fecffbc94bd8508a0a39958c6"]
  is: 45338317
  says: "of its 3.96 billion shares there, 45 could be redeemed at the block"
  for: [notes]
- id: vault-2-owner
  call: "0x4edfab296f8eb15ac0907cf9ecb7079b1679da57"
  fn: "owner()(address)"
  is: "0xf726311f85d45a7fecffbc94bd8508a0a39958c6"
  says: "the Safe owns the vault Apostro Ethena USDe"
  for: [what, evidence-2, whose, notes]
- id: vault-2-wait
  call: "0x4edfab296f8eb15ac0907cf9ecb7079b1679da57"
  fn: "timelock()(uint256)"
  is: 259200
  says: "a new market waits three days there"
  for: [what, notes]
- id: vault-2-guardian
  call: "0x4edfab296f8eb15ac0907cf9ecb7079b1679da57"
  fn: "guardian()(address)"
  is: "0x0000000000000000000000000000000000000000"
  says: "and no guardian can stop it"
  for: [notes]
- id: vault-3-owner
  call: "0x0d2bba9593b9477aa7171de303fb48b2bcd36d29"
  fn: "owner()(address)"
  is: "0xf726311f85d45a7fecffbc94bd8508a0a39958c6"
  says: "the Safe owns the vault Apostro ETH Core"
  for: [what, evidence-2, whose, notes]
- id: vault-3-wait
  call: "0x0d2bba9593b9477aa7171de303fb48b2bcd36d29"
  fn: "timelock()(uint256)"
  is: 172800
  says: "a new market waits two days there"
  for: [what, notes]
- id: vault-3-guardian
  call: "0x0d2bba9593b9477aa7171de303fb48b2bcd36d29"
  fn: "guardian()(address)"
  is: "0x0000000000000000000000000000000000000000"
  says: "and no guardian can stop it"
  for: [notes]
- id: vault-4-owner
  call: "0x214b47c50057efaa7adc1b1c2608c3751cd77d78"
  fn: "owner()(address)"
  is: "0xf726311f85d45a7fecffbc94bd8508a0a39958c6"
  says: "the Safe owns the vault Apostro Resolv USDC"
  for: [what, evidence-2, whose, notes]
- id: vault-4-wait
  call: "0x214b47c50057efaa7adc1b1c2608c3751cd77d78"
  fn: "timelock()(uint256)"
  is: 259200
  says: "a new market waits three days there"
  for: [what, notes]
- id: vault-4-guardian
  call: "0x214b47c50057efaa7adc1b1c2608c3751cd77d78"
  fn: "guardian()(address)"
  is: "0x0000000000000000000000000000000000000000"
  says: "and no guardian can stop it"
  for: [notes]
- id: vault-5-owner
  call: "0xff5b00730ba463994fe0dbf574c538da258bc2ca"
  fn: "owner()(address)"
  is: "0xf726311f85d45a7fecffbc94bd8508a0a39958c6"
  says: "the Safe owns the vault Apostro USDC Core"
  for: [what, evidence-2, whose, notes]
- id: vault-5-wait
  call: "0xff5b00730ba463994fe0dbf574c538da258bc2ca"
  fn: "timelock()(uint256)"
  is: 172800
  says: "a new market waits two days there"
  for: [what, notes]
- id: vault-5-guardian
  call: "0xff5b00730ba463994fe0dbf574c538da258bc2ca"
  fn: "guardian()(address)"
  is: "0x0000000000000000000000000000000000000000"
  says: "and no guardian can stop it"
  for: [notes]
- id: reports-frontier
  call: "0xed9278c5188f37670b33ef3b00729e38260cd5d5"
  fn: "totalAssets()(uint256)"
  is: 9240167453805
  says: "the vault Frontier reports 9,240,167 USDC"
  for: [notes]
- id: reports-resolv
  call: "0x214b47c50057efaa7adc1b1c2608c3751cd77d78"
  fn: "totalAssets()(uint256)"
  is: 6072056922368
  says: "the vault Resolv USDC reports 6,072,056 USDC"
  for: [notes]
- id: vault-run
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/33669b84c37c04853bae4591e7055b0c4049c65b/multisig-power/apostro/run.txt"
  says: "the run on a fork, vault by vault: what two keys take, and who is refused"
  for: [what, evidence-3, justification, whose, notes]
- id: vault-run-test
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/33669b84c37c04853bae4591e7055b0c4049c65b/multisig-power/apostro/Apostro.t.sol"
  says: "the test that made it"
  for: [evidence-3, notes]
- id: curator
  call: "0x4edfab296f8eb15ac0907cf9ecb7079b1679da57"
  fn: "curator()(address)"
  is: "0xc91578e51bce35844e345cc7f733b4bbf6721734"
  says: "the curator, who could also name a market or cancel one"
  for: [notes]
- id: curator-owners
  call: "0xc91578e51bce35844e345cc7f733b4bbf6721734"
  fn: "getOwners()(address[])"
  is: ["0x7063d2bb154c640c5fdc81767c2ccd1b96132865", "0x182a1ecc5df72054ef075227dbfddc282eba58c2", "0x0f01e9688b181b424fdfa0c18301c9aedc6ea454"]
  says: "is a Safe with the same three owners"
  for: [notes]
- id: own-share
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/33669b84c37c04853bae4591e7055b0c4049c65b/multisig-power/apostro/owners-share.txt"
  says: "the three counts of what the Safe holds itself, with the fee shares as the team's"
  for: [whose, notes]
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2027-01-02
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews: []
related: []
---

## What happens

This Safe obeys two of its three owners, all ECDSA keys. A quantum attacker who derives two of them can take all it holds, above all 7,498 aprUSDC. After two or three days it can also take what the vaults the Safe owns haven't lent out: 11,144 USDe and 0.66 ETH at the block.

## Evidence

- [checkNSignatures](https://etherscan.io/address/0xd9db270c1b5e3bd161e8c8503c55ceabee709552#code) recovers each owner's signature with ECDSA and then asks only whether that address is an owner.
- [This Safe](https://etherscan.io/address/0xf726311f85d45a7fecffbc94bd8508a0a39958c6#readProxyContract) needs two of its three owners, none with code. It owns Apostro's vaults, such as [the one for USDe](https://etherscan.io/address/0x4edfab296f8eb15ac0907cf9ecb7079b1679da57#readContract).
- In [a simulation](https://github.com/ethereum/pq-chain-analysis/blob/33669b84c37c04853bae4591e7055b0c4049c65b/multisig-power/apostro/run.txt), two test keys in the owners' places move the vaults' free money into a market of the attacker's, who takes it. With the real owners, or with one key, the Safe refuses.

## Reviewer notes

### Mechanism

execTransaction hashes the call with the Safe's nonce, has checkNSignatures count 2 valid owner approvals, then runs any call or delegatecall. An ordinary signature is recovered with ecrecover, and the address only has to be an owner; the owner's own account is never asked. A contract owner is asked through isValidSignature(bytes,bytes), but only when the submitter picks that form.

Rating: the owners can fix it in place by swapping each key for a contract that checks a post-quantum signature. MEDIUM.

### Checks

- eth_getCode at block 26,740,000: 171 bytes
- Safe proxy: slot 0 at block 26,740,000 holds the singleton 0xd9db270c1b5e3bd161e8c8503c55ceabee709552
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,740,000: no answer
- Sourcify for 0xf726311f85d45a7fecffbc94bd8508a0a39958c6: verified, name GnosisSafeProxy
- Sourcify for 0xd9db270c1b5e3bd161e8c8503c55ceabee709552: verified, name GnosisSafe
- value at block 26,740,000: 0.00 ETH + 3 priced tokens = $1,383
- No module and no guard at the block, so no other key set moves the money.
- What it holds, read for every token it ever received and for positions in the main lending, staking and pool contracts: USDC $1k. `value.usd` doesn't count apfUSDC $3.21M, aprUSDC $1.74M, apcUSDC $76k. Those prices are the vault's own rate, times the price of what it takes in. Of the largest, almost nothing could be redeemed at the block (redeemable).
- The simulation writes test keys into the owner list and changes nothing else.
- `value.usd` is $13,540: $1,383 that the Safe holds, and $12,157 that the run takes from the vaults it owns (11,144 USDe, 0.66 ETH and $1.70), by the tool's prices.
- The vaults: it owns eight. The largest report $9.2M (Frontier), $6.1M (Resolv USDC) and $351k (USDC Core), but at the block almost all of that is lent out in markets with nothing left to withdraw. What borrowers pay back later could be taken the same way.
- Depositors see a new market on chain two or three days before it opens. They can withdraw in that time, but only what isn't lent out. No guardian can stop the market; the curator could, and it is a Safe of the same three owners (curator-owners).
- Whose money: what the Safe holds is the team's. Its shares are fees (fees-1 to fees-3, fees-only), and of the rest, money from accounts nothing ties to the owners is 0.09%, 0.06% and 0.42% of its holdings by three ways of counting (own-share). What the vaults hold is their depositors'. So the value is mixed.

### History

- 2027-01-01: filed for #6610, from the search of contracts by what they hold (#209).
- 2027-01-02: what the owner keys can take from the vaults was run and counted; `whose` is mixed for it (#7481).
