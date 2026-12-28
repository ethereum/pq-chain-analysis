---
id: contract-9718a210-rotate-signer-before-migrating
format: 2
title: 'Cross-chain withdrawals stop if Wormhole guardians take real code'
status: confirmed
severity: HIGH
justification: 'Users can''t make a guardian vouch; past six of 19, messages lock unless the router''s managers set another adapter.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9718a210dd1fc4dfa6d756e55ea89617da5efe77'
  code: bytecode
  code_url: https://etherscan.io/address/0x9718a210dd1fc4dfa6d756e55ea89617da5efe77#code
  copies: 2
  family: e529f189fa158fe089cdcffae17f4042
  upgradeable: 'no'
  admin: '0xd09cab631f02c8d8ce7009b3aa228bdf4aac67bd'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
unfixed: third-party
action: 'Give the router another adapter that doesn''t rest on the guardians, before seven of them take real code.'
evidence_level: bytecode
checks:
- id: code
  code: '0x9718a210dd1fc4dfa6d756e55ea89617da5efe77'
  is: contract
  bytes: 10602
  says: this address runs 10,602 bytes of its own code
  for:
  - notes
- id: execute
  selector: '0x9718a210dd1fc4dfa6d756e55ea89617da5efe77'
  fn: executeVAAv1(bytes)
  says: the code dispatches executeVAAv1, the function that verifies the message
  for:
  - evidence-1
  - what
- id: real13
  call: '0x9718a210dd1fc4dfa6d756e55ea89617da5efe77'
  fn: executeVAAv1(bytes)
  args:
  - '0x01000000070d0065848c11f64539945a2cbf266f0f8465a0c1325da19756dc94cfa150e5241cc924b30d6de0f383ea386b6bc474ea690581c79a7d5333a4b489f4f4a3c221671d0002e146243cee6a9e4eb04339bf61f8073b40b38b5eb4e995068bfe6274aad369de381d0eb00ef10e967735b15d86c979919eb3553e1dc1f5f277f15d7dcfedc8b20004a36c3c81846aae0fee0c4526a7ee86bf19733f06178c1b3c0d6029e5bef3f83a2d67fb1c1020d5b3ec444f1ee6652c2c744635d898071544c51c2bfbc8d5be240105a389564a1e2882a63b50518386451f71ef71d1e1f8425da8d4a19b6f1e8d0f2a420cbcdf93c6f7c7ae5ca94f6f0b81db84614a7afdba084626040d522229abf4010677867f1cb89516509850bed07673956b512d454b3da9f16b3c18f57aafd3394a183f2591f6afa8b570590172437d825bf6f0b5db7f2ac023ce8fc37339119117000728bae652a8523b077ac9d098aacd89abc3d5878f1efc0c67f9380819f49121bc2612c947efc7fc551af5fbc511048a98019bebab9418b807436ae67a6d4846d8000b31132b06455e8e19ff0d06416afc298ef4cff431182c5360e0039cecc1875c806190fd9423cf2f9293261bc64599c09ebcced1125bfdea9ec1b724b941ce4319010c1852aa6f4fac43c02d887591e5ebf2e50b26fe75b2745a67e3028142fc07a7460e2c3c85a909a48c2b4c0ebf193612b54317e1b686459653e61786dc00b714cf010e42ba2e049418930a9b1d222f550b31f86ef51dc8629dcb735be01901bc6d01af2eab43ed40c4dd7bd961341ca35dd92306eb3b239ca6f0f0469ca6f620cca5b1010f7bd39d1de5eb3dbaeb688b80c999a8a1a7a63f673d83d3e99bc27af384de197e79faf6f9a536596e6edfef746f2131e3e4974b902c685e4eeddadc6c7f9613080010e256908ea5ea3d360993a0699b578a9b3eabc2cdd7901e0632d17f316889972d68f27e3b8d990fb7c042a4aebf595edadbb61fc1196e2106fb3e219f9455d24801115ef3b954c6f8c41855758a8da55b5ac61cb8f64f70efea31deb55685ad4e75e61cdd8ce2a256a87aa6984c3d0e23ab0d3610c6b10b7a628b0140ce2619dff8cc001244eb0c386996985df0e7cd4d573450abd99f35d8a2fb5a849195049db87ee0176d1cdf68cdd0ba19baa1ef9a7acf07a100b2a604e0aa57d5874a515de443ff0a016af83e8000000000000600000000000000000000000027389a07d02c3cd8c3d069fcb2ee6aaa160788a2000000000000057b0100020000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000b39c03297e87032ff69f4d42a6698e4c4a934449000000000000000000000000b39c03297e87032ff69f4d42a6698e4c4a93444900128ad08ecbe5b19e728c678540069e34242de1840617cd262522d0bbd1068477ba0000000000000000000000001cef2f51f58712c5a3a7f86158f8869bbb4b79bf00000000000000000000000000000000000000000000000000000000001e8a01'
  reverts_with: '0x936e8933'
  says: a real message with 13 guardian signatures passes the signature check and stops at the sender check (InvalidMessageSender)
  for:
  - evidence-1
  - justification
  - what
- id: set-replaced
  call: '0x9718a210dd1fc4dfa6d756e55ea89617da5efe77'
  fn: executeVAAv1(bytes)
  args:
  - '0x01000000070d0065848c11f64539945a2cbf266f0f8465a0c1325da19756dc94cfa150e5241cc924b30d6de0f383ea386b6bc474ea690581c79a7d5333a4b489f4f4a3c221671d0002e146243cee6a9e4eb04339bf61f8073b40b38b5eb4e995068bfe6274aad369de381d0eb00ef10e967735b15d86c979919eb3553e1dc1f5f277f15d7dcfedc8b20004a36c3c81846aae0fee0c4526a7ee86bf19733f06178c1b3c0d6029e5bef3f83a2d67fb1c1020d5b3ec444f1ee6652c2c744635d898071544c51c2bfbc8d5be240105a389564a1e2882a63b50518386451f71ef71d1e1f8425da8d4a19b6f1e8d0f2a420cbcdf93c6f7c7ae5ca94f6f0b81db84614a7afdba084626040d522229abf4010677867f1cb89516509850bed07673956b512d454b3da9f16b3c18f57aafd3394a183f2591f6afa8b570590172437d825bf6f0b5db7f2ac023ce8fc37339119117000728bae652a8523b077ac9d098aacd89abc3d5878f1efc0c67f9380819f49121bc2612c947efc7fc551af5fbc511048a98019bebab9418b807436ae67a6d4846d8000b31132b06455e8e19ff0d06416afc298ef4cff431182c5360e0039cecc1875c806190fd9423cf2f9293261bc64599c09ebcced1125bfdea9ec1b724b941ce4319010c1852aa6f4fac43c02d887591e5ebf2e50b26fe75b2745a67e3028142fc07a7460e2c3c85a909a48c2b4c0ebf193612b54317e1b686459653e61786dc00b714cf010e42ba2e049418930a9b1d222f550b31f86ef51dc8629dcb735be01901bc6d01af2eab43ed40c4dd7bd961341ca35dd92306eb3b239ca6f0f0469ca6f620cca5b1010f7bd39d1de5eb3dbaeb688b80c999a8a1a7a63f673d83d3e99bc27af384de197e79faf6f9a536596e6edfef746f2131e3e4974b902c685e4eeddadc6c7f9613080010e256908ea5ea3d360993a0699b578a9b3eabc2cdd7901e0632d17f316889972d68f27e3b8d990fb7c042a4aebf595edadbb61fc1196e2106fb3e219f9455d24801115ef3b954c6f8c41855758a8da55b5ac61cb8f64f70efea31deb55685ad4e75e61cdd8ce2a256a87aa6984c3d0e23ab0d3610c6b10b7a628b0140ce2619dff8cc001244eb0c386996985df0e7cd4d573450abd99f35d8a2fb5a849195049db87ee0176d1cdf68cdd0ba19baa1ef9a7acf07a100b2a604e0aa57d5874a515de443ff0a016af83e8000000000000600000000000000000000000027389a07d02c3cd8c3d069fcb2ee6aaa160788a2000000000000057b0100020000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000b39c03297e87032ff69f4d42a6698e4c4a934449000000000000000000000000b39c03297e87032ff69f4d42a6698e4c4a93444900128ad08ecbe5b19e728c678540069e34242de1840617cd262522d0bbd1068477ba0000000000000000000000001cef2f51f58712c5a3a7f86158f8869bbb4b79bf00000000000000000000000000000000000000000000000000000000001e8a01'
  reverts_with: '0x439cc0cd'
  override:
    '0x98f3c9e6e3face36baad05fe09d375ef1464288b':
      stateDiff:
        '0x7613dffd80ba7541d4ea05a3202a3f515d93c4b983db32843fbe26e885c3d900': '0x0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf'
        '0x7613dffd80ba7541d4ea05a3202a3f515d93c4b983db32843fbe26e885c3d901': '0x0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf'
        '0x7613dffd80ba7541d4ea05a3202a3f515d93c4b983db32843fbe26e885c3d902': '0x0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf'
        '0x7613dffd80ba7541d4ea05a3202a3f515d93c4b983db32843fbe26e885c3d903': '0x0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf'
        '0x7613dffd80ba7541d4ea05a3202a3f515d93c4b983db32843fbe26e885c3d904': '0x0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf'
        '0x7613dffd80ba7541d4ea05a3202a3f515d93c4b983db32843fbe26e885c3d905': '0x0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf'
        '0x7613dffd80ba7541d4ea05a3202a3f515d93c4b983db32843fbe26e885c3d906': '0x0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf'
        '0x7613dffd80ba7541d4ea05a3202a3f515d93c4b983db32843fbe26e885c3d907': '0x0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf'
        '0x7613dffd80ba7541d4ea05a3202a3f515d93c4b983db32843fbe26e885c3d908': '0x0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf'
        '0x7613dffd80ba7541d4ea05a3202a3f515d93c4b983db32843fbe26e885c3d909': '0x0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf'
        '0x7613dffd80ba7541d4ea05a3202a3f515d93c4b983db32843fbe26e885c3d90a': '0x0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf'
        '0x7613dffd80ba7541d4ea05a3202a3f515d93c4b983db32843fbe26e885c3d90b': '0x0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf'
        '0x7613dffd80ba7541d4ea05a3202a3f515d93c4b983db32843fbe26e885c3d90c': '0x0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf'
        '0x7613dffd80ba7541d4ea05a3202a3f515d93c4b983db32843fbe26e885c3d90d': '0x0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf'
        '0x7613dffd80ba7541d4ea05a3202a3f515d93c4b983db32843fbe26e885c3d90e': '0x0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf'
        '0x7613dffd80ba7541d4ea05a3202a3f515d93c4b983db32843fbe26e885c3d90f': '0x0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf'
        '0x7613dffd80ba7541d4ea05a3202a3f515d93c4b983db32843fbe26e885c3d910': '0x0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf'
        '0x7613dffd80ba7541d4ea05a3202a3f515d93c4b983db32843fbe26e885c3d911': '0x0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf'
        '0x7613dffd80ba7541d4ea05a3202a3f515d93c4b983db32843fbe26e885c3d912': '0x0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf'
  says: with the bridge's guardian set replaced by another key, the same message fails verification, so the keys
    it checks are that set's
  for:
  - evidence-2
  - justification
  - what
- id: twelve
  call: '0x9718a210dd1fc4dfa6d756e55ea89617da5efe77'
  fn: executeVAAv1(bytes)
  args:
  - '0x01000000070c0065848c11f64539945a2cbf266f0f8465a0c1325da19756dc94cfa150e5241cc924b30d6de0f383ea386b6bc474ea690581c79a7d5333a4b489f4f4a3c221671d0002e146243cee6a9e4eb04339bf61f8073b40b38b5eb4e995068bfe6274aad369de381d0eb00ef10e967735b15d86c979919eb3553e1dc1f5f277f15d7dcfedc8b20004a36c3c81846aae0fee0c4526a7ee86bf19733f06178c1b3c0d6029e5bef3f83a2d67fb1c1020d5b3ec444f1ee6652c2c744635d898071544c51c2bfbc8d5be240105a389564a1e2882a63b50518386451f71ef71d1e1f8425da8d4a19b6f1e8d0f2a420cbcdf93c6f7c7ae5ca94f6f0b81db84614a7afdba084626040d522229abf4010677867f1cb89516509850bed07673956b512d454b3da9f16b3c18f57aafd3394a183f2591f6afa8b570590172437d825bf6f0b5db7f2ac023ce8fc37339119117000728bae652a8523b077ac9d098aacd89abc3d5878f1efc0c67f9380819f49121bc2612c947efc7fc551af5fbc511048a98019bebab9418b807436ae67a6d4846d8000b31132b06455e8e19ff0d06416afc298ef4cff431182c5360e0039cecc1875c806190fd9423cf2f9293261bc64599c09ebcced1125bfdea9ec1b724b941ce4319010c1852aa6f4fac43c02d887591e5ebf2e50b26fe75b2745a67e3028142fc07a7460e2c3c85a909a48c2b4c0ebf193612b54317e1b686459653e61786dc00b714cf010e42ba2e049418930a9b1d222f550b31f86ef51dc8629dcb735be01901bc6d01af2eab43ed40c4dd7bd961341ca35dd92306eb3b239ca6f0f0469ca6f620cca5b1010f7bd39d1de5eb3dbaeb688b80c999a8a1a7a63f673d83d3e99bc27af384de197e79faf6f9a536596e6edfef746f2131e3e4974b902c685e4eeddadc6c7f9613080010e256908ea5ea3d360993a0699b578a9b3eabc2cdd7901e0632d17f316889972d68f27e3b8d990fb7c042a4aebf595edadbb61fc1196e2106fb3e219f9455d24801115ef3b954c6f8c41855758a8da55b5ac61cb8f64f70efea31deb55685ad4e75e61cdd8ce2a256a87aa6984c3d0e23ab0d3610c6b10b7a628b0140ce2619dff8cc006af83e8000000000000600000000000000000000000027389a07d02c3cd8c3d069fcb2ee6aaa160788a2000000000000057b0100020000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000b39c03297e87032ff69f4d42a6698e4c4a934449000000000000000000000000b39c03297e87032ff69f4d42a6698e4c4a93444900128ad08ecbe5b19e728c678540069e34242de1840617cd262522d0bbd1068477ba0000000000000000000000001cef2f51f58712c5a3a7f86158f8869bbb4b79bf00000000000000000000000000000000000000000000000000000000001e8a01'
  reverts_with: '0x439cc0cd'
  says: the same message with 12 of its 13 signatures fails verification
  for:
  - evidence-1
  - justification
  - what
- id: set-size
  storage: '0x98f3c9e6e3face36baad05fe09d375ef1464288b'
  slot: '0xacd8ef244210bb6898e73c48bf820ed8ecc857a3bab8d79c10e4fa92b1e9ca65'
  is: 19
  says: guardian set 7 holds 19 keys in the bridge's storage
  for:
  - evidence-2
  - what
- id: index
  call: '0x98f3c9e6e3face36baad05fe09d375ef1464288b'
  fn: getCurrentGuardianSetIndex()(uint32)
  is: 7
  says: guardian set 7 is the bridge's current set
  for:
  - evidence-2
- id: stored
  source: '0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0'
  file: /contracts/State.sol
  line: 26
  has: mapping(uint32 => Structs.GuardianSet) guardianSets;
  says: the guardian sets are a mapping in the bridge's storage
  for:
  - what
- id: first-key
  storage: '0x98f3c9e6e3face36baad05fe09d375ef1464288b'
  slot: '0x7613dffd80ba7541d4ea05a3202a3f515d93c4b983db32843fbe26e885c3d900'
  is: '0x0000000000000000000000005893b5a76c3f739645648885bdccc06cd70a3cd3'
  says: the first key of guardian set 7 is 0x5893b5a7...
  for:
  - notes
- id: replace
  source: '0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0'
  file: /contracts/Governance.sol
  line: 79
  has: function submitNewGuardianSet(bytes memory _vm) public {
  says: a public function installs a new guardian set from a governance message
  for:
  - action
  - evidence-3
  - justification
  - what
- id: quorum
  source: '0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0'
  file: /contracts/Messages.sol
  line: 175
  has: return ((numGuardians * 2) / 3) + 1;
  says: a message needs two thirds of the guardians plus one, 13 of 19
  for:
  - action
  - evidence-3
  - justification
- id: adapter
  call: '0x9718a210dd1fc4dfa6d756e55ea89617da5efe77'
  data: '0x4e4e3e990000000000000000000000000000000000000000000000000000000000000064'
  is: '0x000000000000000000000000000000000000000000000000000000000000000600000000000000000000000045060a047b64423179e52a9b082e19444711a084'
  says: Wormhole chain 6 has an adapter registered, with sender 0x45060a047b64423179e52a9b082e19444711a084
  for:
  - notes
- id: gate
  call: '0x9718a210dd1fc4dfa6d756e55ea89617da5efe77'
  fn: executeVAAv1(bytes)
  args:
  - '0x01000000070d0065848c11f64539945a2cbf266f0f8465a0c1325da19756dc94cfa150e5241cc924b30d6de0f383ea386b6bc474ea690581c79a7d5333a4b489f4f4a3c221671d0002e146243cee6a9e4eb04339bf61f8073b40b38b5eb4e995068bfe6274aad369de381d0eb00ef10e967735b15d86c979919eb3553e1dc1f5f277f15d7dcfedc8b20004a36c3c81846aae0fee0c4526a7ee86bf19733f06178c1b3c0d6029e5bef3f83a2d67fb1c1020d5b3ec444f1ee6652c2c744635d898071544c51c2bfbc8d5be240105a389564a1e2882a63b50518386451f71ef71d1e1f8425da8d4a19b6f1e8d0f2a420cbcdf93c6f7c7ae5ca94f6f0b81db84614a7afdba084626040d522229abf4010677867f1cb89516509850bed07673956b512d454b3da9f16b3c18f57aafd3394a183f2591f6afa8b570590172437d825bf6f0b5db7f2ac023ce8fc37339119117000728bae652a8523b077ac9d098aacd89abc3d5878f1efc0c67f9380819f49121bc2612c947efc7fc551af5fbc511048a98019bebab9418b807436ae67a6d4846d8000b31132b06455e8e19ff0d06416afc298ef4cff431182c5360e0039cecc1875c806190fd9423cf2f9293261bc64599c09ebcced1125bfdea9ec1b724b941ce4319010c1852aa6f4fac43c02d887591e5ebf2e50b26fe75b2745a67e3028142fc07a7460e2c3c85a909a48c2b4c0ebf193612b54317e1b686459653e61786dc00b714cf010e42ba2e049418930a9b1d222f550b31f86ef51dc8629dcb735be01901bc6d01af2eab43ed40c4dd7bd961341ca35dd92306eb3b239ca6f0f0469ca6f620cca5b1010f7bd39d1de5eb3dbaeb688b80c999a8a1a7a63f673d83d3e99bc27af384de197e79faf6f9a536596e6edfef746f2131e3e4974b902c685e4eeddadc6c7f9613080010e256908ea5ea3d360993a0699b578a9b3eabc2cdd7901e0632d17f316889972d68f27e3b8d990fb7c042a4aebf595edadbb61fc1196e2106fb3e219f9455d24801115ef3b954c6f8c41855758a8da55b5ac61cb8f64f70efea31deb55685ad4e75e61cdd8ce2a256a87aa6984c3d0e23ab0d3610c6b10b7a628b0140ce2619dff8cc001244eb0c386996985df0e7cd4d573450abd99f35d8a2fb5a849195049db87ee0176d1cdf68cdd0ba19baa1ef9a7acf07a100b2a604e0aa57d5874a515de443ff0a016af83e8000000000000600000000000000000000000027389a07d02c3cd8c3d069fcb2ee6aaa160788a2000000000000057b0100020000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000b39c03297e87032ff69f4d42a6698e4c4a934449000000000000000000000000b39c03297e87032ff69f4d42a6698e4c4a93444900128ad08ecbe5b19e728c678540069e34242de1840617cd262522d0bbd1068477ba0000000000000000000000001cef2f51f58712c5a3a7f86158f8869bbb4b79bf00000000000000000000000000000000000000000000000000000000001e8a01'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: '0x936e8933'
  says: a call from an address that holds no role reaches the same sender check, so no role gate closes the path
  for:
  - notes
- id: in-use
  logs: '0x9718a210dd1fc4dfa6d756e55ea89617da5efe77'
  topic: '0xe67eb503cf485234ab302b4fc4367bde84537b766699b3ba2d023f44ce8af301'
  from: 24706000
  to: 24707000
  min: 1
  says: this address sent a message of its own at block 24,706,109, so it is in use
  for:
  - notes
- id: no-stored-sig
  bytecode: '0x9718a210dd1fc4dfa6d756e55ea89617da5efe77'
  has: 637556a6ea
  absent: true
  says: the code has no function 0x7556a6ea, the stored-signature function of the other contract
  for:
  - notes
- id: "router-adapter"
  call: "0x4701fd475d90365a64a1c58fa8932bfa83f4d48f"
  fn: "getAdapter(uint16)(address)"
  args: [6]
  is: "0x9718a210dd1fc4dfa6d756e55ea89617da5efe77"
  says: "the router has this contract as adapter 6"
  for:
  - what
  - justification
  - notes
- id: "router-add"
  source: "0x4701fd475d90365a64a1c58fa8932bfa83f4d48f"
  file: "contracts/bridge/BridgeRouter.sol"
  line: 50
  has: "function addAdapter(uint16 adapterId, IBridgeAdapter adapter) external onlyRole(MANAGER_ROLE) {"
  says: "the router's managers can add another adapter"
  for:
  - what
  - justification
  - notes
  - action
- id: "router-add-safe"
  call: "0x4701fd475d90365a64a1c58fa8932bfa83f4d48f"
  data: "0x97979f5500000000000000000000000000000000000000000000000000000000000000c8000000000000000000000000d09cab631f02c8d8ce7009b3aa228bdf4aac67bd"
  from: "0xd09cab631f02c8d8ce7009b3aa228bdf4aac67bd"
  is: "0x"
  says: "the Safe that manages the router can add an adapter"
  for:
  - what
  - justification
  - notes
  - action
- id: "safe-three"
  call: "0xd09cab631f02c8d8ce7009b3aa228bdf4aac67bd"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "that Safe acts on three signatures"
  for:
  - notes
- id: "older-paid"
  tx: "0x952f58b19a0259819637003481aab8068585851119338ac2c04013a2ebe3697b"
  to: "0x13b62003c8b126ec0748376e7ab22f79fb8bbdf2"
  ok: true
  says: "a real guardian-signed message to the older copy succeeded"
  for:
  - what
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-9718a210r, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-63, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: PQ-17, INFORMATIONAL, a candidate from unverified code: the row''s one-stored-signer reading was
    wrong, but the pattern holds. executeVAAv1 (0x53c6f0dc) recovers each guardian signature and matches it against
    the 19-key Wormhole guardian set that the bridge 0x98f3c9e6 holds (mapping at slot 2, current set 7), so a guardian
    whose account takes real code stops counting until the set is replaced. The keys are Wormhole''s, not this contract''s:
    submitNewGuardianSet (Governance.sol 79-111) replaces the set with 13 of 19 signatures, and no setter here writes
    a signer. The path is live: a real 13-signature VAA passes the signature check and stops at InvalidMessageSender,
    the same VAA with 12 signatures fails, relabelling one signature''s guardian index fails with VerificationFailed,
    and overriding the 19 key slots of guardianSets[7] in the bridge''s storage fails the same way. Both refuters
    re-ran all of that themselves; the refuter also confirmed all 19 keys are EOAs at the block and that the replacement
    needs the current set. The study''s replay 0x952f58b1 is sent to the sibling 0xdab5b2b4, not this address, and
    is absent from replays.tsv, so it is not cited; its failure under EIP-8151 is the separate sender-gas row the
    study files, which the refuter suggested linking in ruled_out (not done, to keep the card as checked).'
- who: "reader-63"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds: executeVAAv1 reads the Wormhole bridge's guardian set (set 7, 19 keys at slot 2 of 0x98f3c9e6), recovers each signature with ecrecover and compares it with guardians[signature.guardianIndex], a real 13-signature VAA passes while 12 fail and swapping the stored keys fails verification, and submitNewGuardianSet replaces the set with a 13-of-19 quorum."
  claims: "3f545d2dfd3c214b2aae076af416e5d54f79546bef8cc8bc44293dcd85365f9c"
- who: "skylenet:T-01a2bd96-b4b4-77f2-bdcd-5038629a1be2, DeepSeek"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: 13 of 19 guardians are needed; 12 signatures fail while 13 reach the sender check, set 7 holds 19 keys, and the router's 3-signature Safe can add another adapter."
  claims: "0e5e061dff82d94b4971744e35cde80196d7d87c1e28566a4520ab1ec119fe13"
related: []
---

## What happens

This adapter hands messages from other chains to a bridge router, withdrawals to users among them, once 13 of 19 Wormhole guardians signed with ECDSA. If seven take real code, none passes, and users wait until the router's managers add another adapter. They can't make a guardian vouch.

## Evidence

- [executeVAAv1](https://etherscan.io/address/0x9718a210dd1fc4dfa6d756e55ea89617da5efe77#code) passes a real 13-signature message to its sender check; with 12 signatures it fails.
- [The bridge](https://etherscan.io/address/0x98f3c9e6e3face36baad05fe09d375ef1464288b#code) holds the set: 19 keys at index 7. With those keys swapped out, the same message fails verification.
- [Its governance](https://etherscan.io/address/0x3c3d457f1522d3540ab3325aa5f1864e34cba9d0#code) replaces the set when 13 of the 19 sign.

## Reviewer notes

### Mechanism

executeVAAv1 (selector 0x53c6f0dc) parses the message and verifies it in a helper that calls getCurrentGuardianSetIndex() and getGuardianSet(index) on the Wormhole bridge 0x98f3c9e6e3face36baad05fe09d375ef1464288b. The set is the bridge's guardianSets mapping (State.sol line 26, storage slot 2); set 7 holds 19 keys (slot 0xacd8ef24..., first key 0x5893b5a7...). The helper requires 13 signatures, recovers each with STATICCALL to 0x01 given all gas (0x282d) and compares the recovered address with guardians[signature.guardianIndex] (0x2834-0x284d). After verification executeVAAv1 compares the emitter and calls the bridge router's receiveMessage (0x9292086d). The bridge's public submitNewGuardianSet(bytes) (Governance.sol line 79) installs a new set from a governance message signed by the current one, quorum (n*2)/3+1 (Messages.sol line 175). Anyone may send executeVAAv1 with the signed message. The older copy of this code paid a user 0.02 WBTC in transaction 0x952f58b1. The one who loses can't make the signer vouch, and no function called directly replaces it: unfixed third-party (patterns.md, PQ-17). Rated HIGH, like contract-4074ab30: others' funds would lock for good, and a setting by a live admin, the router's 3-signature Safe, prevents it.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: Not a key this contract stores: the only ecrecover compares the recovered address with an entry of the set the Wormhole bridge returns; this contract's setters (setQuoterAddress, setRefundAddress, addChain, removeChain) write no signer.
- Ruled out: Not a dead path: chain 6 has an adapter registered, a real 13-signature message reaches the sender check at the block, and a call from 0x1111111111111111111111111111111111111111 reaches the same check.
- Ruled out: Not one key: set 7 holds 19 keys, and 12 signatures fail where 13 pass.
- Ruled out: The study's replay 0x952f58b19a0259819637003481aab8068585851119338ac2c04013a2ebe3697b is sent to the router 0x13b62003C8b126Ec0748376e7ab22F79Fb8bbDF2, which delivers it to the other copy 0xdab5b2b44cbec9979b6f8df92ffc479ba2d5f821; nothing in it calls this address, so it is not cited.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ and re-rated from INFORMATIONAL to HIGH: someone other than the signer loses and can't make it vouch (#6011).
