---
id: nervemultisigwalletii-6758d4c4-signer-quorum
format: 2
title: "Retired bridge pays out on ten of 15 managers' forgeable signatures"
status: confirmed
severity: MEDIUM
justification: "Ten forged keys pay out what is left; the owner can send the ETH to the successor."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x6758d4c4734ac7811358395a8e0c3832ba6ac624"
  name: "NerveMultiSigWalletII"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x6758d4c4734ac7811358395a8e0c3832ba6ac624#code
  proxy_of:
  copies: 1
  family:
  upgradeable:
  admin: "0x3250dabb584f7fea1bafaff6000ffbbd2f419a15"
value:
  usd: 14
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Send what is left to the successor contract."
evidence_level: source
checks:
- id: "ecdsa"
  source: "0x6758d4c4734ac7811358395a8e0c3832ba6ac624"
  file: "NerveMultiSigWalletII.sol"
  line: 1019
  has: "address mAddress = ecrecovery(hash, sign);"
  says: "each signature is recovered with the ecrecover precompile"
  for: [what, evidence-1, justification, action]
- id: "count"
  source: "0x6758d4c4734ac7811358395a8e0c3832ba6ac624"
  file: "NerveMultiSigWalletII.sol"
  lines: [1022, 1024]
  has: "if (managers[mAddress] == 1) {"
  says: "a recovered address counts only when it is a stored manager"
  for: [evidence-1, what]
- id: "quorum"
  source: "0x6758d4c4734ac7811358395a8e0c3832ba6ac624"
  file: "NerveMultiSigWalletII.sol"
  line: 1008
  has: "return sManagersCount >= current_min_signatures;"
  says: "the count of manager signatures must reach current_min_signatures"
  for: [what, evidence-1, justification]
- id: "withdraw"
  source: "0x6758d4c4734ac7811358395a8e0c3832ba6ac624"
  file: "NerveMultiSigWalletII.sol"
  lines: [928, 944]
  has: "require(validSignature(vHash, signatures), \"Valid signatures fail\");"
  says: "withdrawals require the managers' signatures"
  for: [what, evidence-1]
- id: "change"
  source: "0x6758d4c4734ac7811358395a8e0c3832ba6ac624"
  file: "NerveMultiSigWalletII.sol"
  lines: [960, 973]
  has: "removeManager(removes);"
  says: "createOrSignManagerChange adds and removes managers once the quorum signs"
  for: [notes]
- id: "minsig"
  call: "0x6758d4c4734ac7811358395a8e0c3832ba6ac624"
  fn: "current_min_signatures()(uint8)"
  is: 10
  says: "10 manager signatures are required at the block"
  for: [what, evidence-1, justification]
- id: "mcount"
  storage: "0x6758d4c4734ac7811358395a8e0c3832ba6ac624"
  slot: "0x8"
  is: 15
  says: "managerArray holds 15 managers"
  for: [what]
- id: "upgraded"
  call: "0x6758d4c4734ac7811358395a8e0c3832ba6ac624"
  fn: "upgrade()(bool)"
  is: true
  says: "the upgrade flag is set"
  for: [what, evidence-2, justification]
- id: "upaddr"
  call: "0x6758d4c4734ac7811358395a8e0c3832ba6ac624"
  fn: "upgradeContractAddress()(address)"
  is: "0xc707e0854da2d72c90a7453f8dc224dd937d7e82"
  says: "the successor contract is recorded"
  for: [evidence-2, action]
- id: "sweep"
  source: "0x6758d4c4734ac7811358395a8e0c3832ba6ac624"
  file: "NerveMultiSigWalletII.sol"
  lines: [1190, 1194]
  has: "address(uint160(upgradeContractAddress)).transfer(address(this).balance);"
  says: "the owner can send all ETH to the successor once upgrade is set"
  for: [evidence-2, justification, action]
- id: "ownerlive"
  nonce: "0x3250dabb584f7fea1bafaff6000ffbbd2f419a15"
  is: 232
  says: "the owner is a live account"
  for: [notes]
- id: "crossout"
  source: "0x6758d4c4734ac7811358395a8e0c3832ba6ac624"
  file: "NerveMultiSigWalletII.sol"
  lines: [1231, 1251]
  has: "emit CrossOutFunds(from, to, amount, ERC20);"
  says: "users deposit ETH and tokens here to cross them to another chain"
  for: [whose]
- id: "signed-pay"
  call: "0x6758d4c4734ac7811358395a8e0c3832ba6ac624"
  data: "0xab6c2b1000000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000000000beef000000000000000000000000000000000000000000000000001ee89a998bc000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000120000000000000000000000000000000000000000000000000000000000000004061616161616161616161616161616161616161616161616161616161616161616161616161616161616161616161616161616161616161616161616161616161000000000000000000000000000000000000000000000000000000000000028a0e1308e68747111e5dd2f7b101063c9a360b32e8a7eab9ca880542c5de032a3c272996238d03b71d2e30fc1b52b6cb87f34f25e4e5db63e4a23fa41128762cd91b90dab6a8b17e32759b4aac177da8b86f44b6c96264524aa0581a89d040af841d765d4584b810bf28c85ee11cf615794d0a94b09e724cab32c9fa721c70daee9d1bec913c413b6ad89a565cd793cb11c012a61b44b54555da44d9a7bde6f2fb6d100ee190096692201a9b1e22c03e75d10df9c8e43b8647bfd2f1cdd8db5257f1231b2a0208ed9b8d7731659f8158c70cc5ad8d9e2515af8693b17ce200ed90b0ecdb3c3ffe8f678032145150b010677794ea7a10ac708b6dd02c7668367873efe2221bb0c9cc4c872dd7d0b886f80f9568c2da6b557d7159903263a32cf8199bbab4c96c544dac0b0c677ccb900723c74919b69b5f96e1e4c3f53531586cc8f999fda11c9d1723d82fe3d303413c559adc6e9ca2914126375a6ee0f826903d3014d9b26a44f8bbd0656a780a518df1703d60dfef0042c0cb8ff016295e30120acd74e40d1ccbddf5b721c170a6696bd5199e442b717201cbf5c6c7a40caf2c15b51b8f5e497f5eab8000d2656c4e19cefaab4355b41a5d77b2699549a6f19fe933cf0c900f1c3f513675cdaa98ec77c5e7c54542bb5eecc978b91541d2d15113119df67755a7745a70c1a95087a5ebf1d3998a12ffa6889a0cc92ff6c4e6da06bfb266d715701b9eb5138e18bdc22db0312f43e3c3c6908bdc00f8517f8d543ed84deccdc0b2167203fc1af61f759414c3f6daa9447074b07b8e4963ed4b81301133a01ec2da121c3e38710358677014031f1affb8a012b0fd239b119755970e17558ef8b0c03b173ad559fd84f6f833ae2a11cde640c72409e5d4ffe67095fb944998f32c4e83a61b00000000000000000000000000000000000000000000"
  from: "0xd2431ca38735c2fd438e2caa23f094191d89675b"
  override: {"0x6758d4c4734ac7811358395a8e0c3832ba6ac624":{"stateDiff":{"0x60f54e99becb7f0d8b71b38d01ad93ae1a7ad70b1697f995dceb74a1fed6bc13":"0x0000000000000000000000000000000000000000000000000000000000000001","0xd1762c5382a8ece63f23cdd0b9759302b3bda80a9878619b6b22d6345afa3589":"0x0000000000000000000000000000000000000000000000000000000000000001","0xc959eb882bd382808530aa2407f6ce0b941f46f3b5d52a40a6523b3c188da28e":"0x0000000000000000000000000000000000000000000000000000000000000001","0x5038b6bfae3746d2fbd241f5f1fa129d9a49f30535f2204e2cda5c840b4b3c22":"0x0000000000000000000000000000000000000000000000000000000000000001","0x29c933510c8074de054eb9a64677cfcd42210a8e75d8fe649ba0ec2419034fcb":"0x0000000000000000000000000000000000000000000000000000000000000001","0x4f5bd836373898858fd0107b586fec70e3870c047488b3ad07aae5f5135cc43a":"0x0000000000000000000000000000000000000000000000000000000000000001","0x43a2c2ddde08ac66567bd24d0ab6d6efc377f18f77a35a91eb43d007fe3a1d75":"0x0000000000000000000000000000000000000000000000000000000000000001","0xf3e7dfdbaba9702a887583a2f64d0dd50263881b82ff7d0301062d663f3742b8":"0x0000000000000000000000000000000000000000000000000000000000000001","0xbcf510db749ddbc9ee0ea5357956e2fe3e6f2c2c8a118c03463d9361f247eac3":"0x0000000000000000000000000000000000000000000000000000000000000001","0xa44579f4a3afa6e020713a0c8aa672f702f52826fd9d2814b9ff551034e0855a":"0x0000000000000000000000000000000000000000000000000000000000000001"}}}
  is: "0x"
  says: "a withdrawal of the 0.0087 ETH to 0x...beef, signed by ten test keys set as managers and sent by one of them, passes"
  for: [what, evidence-1, justification]
- id: "signed-pay-one"
  call: "0x6758d4c4734ac7811358395a8e0c3832ba6ac624"
  data: "0xab6c2b1000000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000000000beef000000000000000000000000000000000000000000000000001ee89a998bc000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000120000000000000000000000000000000000000000000000000000000000000004061616161616161616161616161616161616161616161616161616161616161616161616161616161616161616161616161616161616161616161616161616161000000000000000000000000000000000000000000000000000000000000028a0e1308e68747111e5dd2f7b101063c9a360b32e8a7eab9ca880542c5de032a3c272996238d03b71d2e30fc1b52b6cb87f34f25e4e5db63e4a23fa41128762cd91b90dab6a8b17e32759b4aac177da8b86f44b6c96264524aa0581a89d040af841d765d4584b810bf28c85ee11cf615794d0a94b09e724cab32c9fa721c70daee9d1bec913c413b6ad89a565cd793cb11c012a61b44b54555da44d9a7bde6f2fb6d100ee190096692201a9b1e22c03e75d10df9c8e43b8647bfd2f1cdd8db5257f1231b2a0208ed9b8d7731659f8158c70cc5ad8d9e2515af8693b17ce200ed90b0ecdb3c3ffe8f678032145150b010677794ea7a10ac708b6dd02c7668367873efe2221bb0c9cc4c872dd7d0b886f80f9568c2da6b557d7159903263a32cf8199bbab4c96c544dac0b0c677ccb900723c74919b69b5f96e1e4c3f53531586cc8f999fda11c9d1723d82fe3d303413c559adc6e9ca2914126375a6ee0f826903d3014d9b26a44f8bbd0656a780a518df1703d60dfef0042c0cb8ff016295e30120acd74e40d1ccbddf5b721c170a6696bd5199e442b717201cbf5c6c7a40caf2c15b51b8f5e497f5eab8000d2656c4e19cefaab4355b41a5d77b2699549a6f19fe933cf0c900f1c3f513675cdaa98ec77c5e7c54542bb5eecc978b91541d2d15113119df67755a7745a70c1a95087a5ebf1d3998a12ffa6889a0cc92ff6c4e6da06bfb266d715701b9eb5138e18bdc22db0312f43e3c3c6908bdc00f8517f8d543ed84deccdc0b2167203fc1af61f759414c3f6daa9447074b07b8e4963ed4b81301133a01ec2da121c3e38710358677014031f1affb8a012b0fd239b119755970e17558ef8b0c03b173ad559fd84f6f833ae2a11cde640c72409e5d4ffe67095fb944998f32c4e83a61b00000000000000000000000000000000000000000000"
  from: "0xd2431ca38735c2fd438e2caa23f094191d89675b"
  override: {"0x6758d4c4734ac7811358395a8e0c3832ba6ac624":{"stateDiff":{"0x60f54e99becb7f0d8b71b38d01ad93ae1a7ad70b1697f995dceb74a1fed6bc13":"0x0000000000000000000000000000000000000000000000000000000000000001"}}}
  reverts_with: "Valid signatures fail"
  says: "the same withdrawal is refused when only its sender is a manager"
  for: [what, evidence-1]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2aa28-c532-748a-bf58-95125984e053, Anthropic Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: signed-pay pays the ETH on ten test-key managers and signed-pay-one refuses it with one; minsig and mcount read 10 of 15; upgraded and sweep show the owner's move to the successor"
  claims: "f37d88b92893ad50d9c6fadad32ca9d073666136bd9f0976db8ad2355bf3336f"
related:
- nervemultisigwalletii-6758d4c4-rotate-signer-before-migrating
---

## What happens

This bridge wallet moved to a successor in 2021 but still holds some ETH. It still pays withdrawals when ten of its 15 managers sign with ECDSA. A quantum attacker who derives ten of those keys can sign the rest to any address.

## Evidence

- [createOrSignWithdraw](https://etherscan.io/address/0x6758d4c4734ac7811358395a8e0c3832ba6ac624#code) recovers each signature with ecrecover and needs ten stored managers.
- [The successor](https://etherscan.io/address/0xc707e0854da2d72c90a7453f8dc224dd937d7e82) is recorded, and the owner can send the ETH there.

## Reviewer notes

### Mechanism

createOrSignWithdraw (NerveMultiSigWalletII 928-957) calls validSignature: getManagerFromSignatures (1011-1033) recovers each signature with the precompile, counts it when managers[recovered] == 1, and needs current_min_signatures (10). It doesn't look at the upgrade flag, so the path stays open: ten test keys set as managers, one of them sending, withdraw the ETH. Manager changes take the same signatures. With the flag set, the owner sends all ETH to the successor (1190-1194). Rated MEDIUM (exposure rubric, step 3): the owner moves the funds.

### Checks

- eth_getCode at block 26,700,000: 14,708 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() at block 26,700,000: 0x3250dabb584f7fea1bafaff6000ffbbd2f419a15
- Sourcify for 0x6758d4c4734ac7811358395a8e0c3832ba6ac624: verified, name NerveMultiSigWalletII
- value at block 26,700,000: 0.01 ETH + 0 priced tokens = $14
- Ruled out: the upgrade flag closing withdrawals: they don't check it.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-24: checked by a second reader with a withdrawal signed by test keys; MEDIUM kept: the sweep moves the ETH to a successor that checks the same kind of signatures.
