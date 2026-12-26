---
id: contract-c1574fe0-signature-rechecked
format: 2
title: Channel receivers lose paid tokens if the sender's account takes real code
status: confirmed
severity: CRITICAL
justification: "No update path: the receiver's answer to a low close needs the signature of a sender that has taken real code."
category: voided-by-migration
pattern: PQ-15
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0xc1574fe0c36ebd7787e75302634917fd24e7ea90"
  name:
  project:
  label:
  code: decompiled
  code_url: code/aadc8a77f42a683f78a35db88754196cde35357b4ddea6674b64b0d5a2754498.sol
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xc5075799c8d1e286bc7dc0f285668499ddb5286d"
value:
  usd: 0
  whose: 
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Leave the message contract unset and open no channels here: nobody can change the signature check."
evidence_level: bytecode
checks:
- id: ecrecover
  bytecode: '0xc1574fe0c36ebd7787e75302634917fd24e7ea90'
  has: 15156116f057600080fd5b6020850151925060408501519150606085015160001a9050601b8160ff16101561171b57601b810190505b601b8160ff1614806117305750601c8160ff16145b151561173b57600080fd5b600186828585604051600081526020016040526000604051602001526040518085600019166000191681526020018460ff1660ff16815260200183600019166000191681526020018260001916600019168152602001945050505050602060405160208103908084039060008661646e5a03f1
  says: this contract recovers signers with ecrecover in its own code
  for:
  - what
  - evidence-1
  - evidence-2
  - justification
- id: close
  selector: '0xc1574fe0c36ebd7787e75302634917fd24e7ea90'
  fn: uncooperativeClose(address,uint32,uint192,bytes)
  says: the sender starts a close, or the receiver settles one, on a balance the sender signed
  for:
  - what
  - evidence-1
- id: coop-close
  selector: '0xc1574fe0c36ebd7787e75302634917fd24e7ea90'
  fn: cooperativeClose(address,uint32,uint192,bytes,bytes)
  says: the sender can also close at once with the receiver's closing signature
  for:
  - notes
- id: settle
  selector: '0xc1574fe0c36ebd7787e75302634917fd24e7ea90'
  fn: settle(address,uint32)
  says: the sender settles after the challenge period
  for:
  - what
  - justification
- id: token
  call: '0xc1574fe0c36ebd7787e75302634917fd24e7ea90'
  fn: token()(address)
  is: '0x255aa6df07540cb5d3d297f0d0d4d84cb52bc8e6'
  says: the channels hold this token
  for:
  - evidence-2
- id: held
  call: '0x255aa6df07540cb5d3d297f0d0d4d84cb52bc8e6'
  fn: balanceOf(address)(uint256)
  args:
  - '0xc1574fe0c36ebd7787e75302634917fd24e7ea90'
  is: '0'
  says: the contract holds 0 RDN
  for:
  - evidence-2
  - whose
- id: period
  call: '0xc1574fe0c36ebd7787e75302634917fd24e7ea90'
  fn: challenge_period()(uint32)
  is: '8640'
  says: the challenge period
  for:
  - notes
- id: owner
  call: '0xc1574fe0c36ebd7787e75302634917fd24e7ea90'
  fn: owner_address()(address)
  is: '0xc5075799c8d1e286bc7dc0f285668499ddb5286d'
  says: the owner address
  for:
  - admin
- id: version
  selector: '0xc1574fe0c36ebd7787e75302634917fd24e7ea90'
  fn: setLatestVersionAddress(address)
  says: the owner can point to a newer version
  for:
  - admin
  - upgradeable
- id: no-upgrade
  selector: '0xc1574fe0c36ebd7787e75302634917fd24e7ea90'
  fn: upgradeTo(address)
  absent: true
  says: there is no upgrade function
  for:
  - upgradeable
- id: eip-amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: the amended EIP-8151 lets only the signer's own code vouch, and a warm signer only lowers the price
  for:
  - what
  - justification
- id: answer-ok
  call: '0xc1574fe0c36ebd7787e75302634917fd24e7ea90'
  data: '0x8df48935000000000000000000000000317b0b6b0e320368a3b5deedc58653aa0e342ac60000000000000000000000000000000000000000000000000000000000000005000000000000000000000000000000000000000000000000000000000000038400000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000041067a55b8b35899be011bb868f0f1deb7aea034f2e5f250ea390165a427d0513d28b6e2f680b29be9dd3c111b5f1fc8891e92162bbe95703d9255c7cb0f867b9b1c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x317b0b6b0e320368a3b5deedc58653aa0e342ac6'
  override:
    '0xc1574fe0c36ebd7787e75302634917fd24e7ea90':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000002': '0x0000000000000000000000003333333333333333333333333333333333333333'
        '0xfdf78ed1c457086ca7c7db5ad01a30abf4b768103808b3267391ce1784e25289': '0x00000000000000050000000000000000000000000000000000000000000003e8'
        '0x1f099a0abf8a76741c2cb0568a6c6bfd7f8b142e58a694430ee5c87d11130f2f': '0x000000000196ebe000000000000000000000000000000000000000000000000a'
    '0x3333333333333333333333333333333333333333':
      code: '0x3660006000373660002060005260206000f3'
    '0x255aa6df07540cb5d3d297f0d0d4d84cb52bc8e6':
      code: '0x600160005260206000f3'
  is: '0x'
  says: in a test channel where the sender started a close on 10, the receiver settles on 900 with the sender's signature
  for:
  - what
  - evidence-1
  - justification
- id: answer-refused
  call: '0xc1574fe0c36ebd7787e75302634917fd24e7ea90'
  data: '0x8df48935000000000000000000000000317b0b6b0e320368a3b5deedc58653aa0e342ac60000000000000000000000000000000000000000000000000000000000000005000000000000000000000000000000000000000000000000000000000000038400000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000041db81bde75caed31e08d826cc31a19536cc82e56e5319a4895b2cbe39fcd80895642383ae7304eb61ba3f9f57aa4c0f5c2bf676f83b15e8311735f4c2e317fb741c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x317b0b6b0e320368a3b5deedc58653aa0e342ac6'
  override:
    '0xc1574fe0c36ebd7787e75302634917fd24e7ea90':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000002': '0x0000000000000000000000003333333333333333333333333333333333333333'
        '0xfdf78ed1c457086ca7c7db5ad01a30abf4b768103808b3267391ce1784e25289': '0x00000000000000050000000000000000000000000000000000000000000003e8'
        '0x1f099a0abf8a76741c2cb0568a6c6bfd7f8b142e58a694430ee5c87d11130f2f': '0x000000000196ebe000000000000000000000000000000000000000000000000a'
    '0x3333333333333333333333333333333333333333':
      code: '0x3660006000373660002060005260206000f3'
    '0x255aa6df07540cb5d3d297f0d0d4d84cb52bc8e6':
      code: '0x600160005260206000f3'
  reverts: true
  says: the same answer signed by another key is refused
  for:
  - what
  - evidence-1
  - justification
- id: message-unset
  call: '0xc1574fe0c36ebd7787e75302634917fd24e7ea90'
  data: '0x6c9102a3'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the contract that builds the signed message is not set at the block
  for:
  - what
  - evidence-2
  - action
  - notes
- id: owner-sets-message
  call: '0xc1574fe0c36ebd7787e75302634917fd24e7ea90'
  data: '0x2d8cae0a000000000000000000000000255aa6df07540cb5d3d297f0d0d4d84cb52bc8e6'
  from: '0xc5075799c8d1e286bc7dc0f285668499ddb5286d'
  is: '0x'
  says: the owner can set it
  for:
  - evidence-2
  - action
  - notes
- id: deposit-ok
  call: '0xc1574fe0c36ebd7787e75302634917fd24e7ea90'
  data: '0x5989c283000000000000000000000000317b0b6b0e320368a3b5deedc58653aa0e342ac60000000000000000000000000000000000000000000000000de0b6b3a7640000'
  from: '0x9add95b696bbbbcab9846eff99b8fa432cbb7ae1'
  override:
    '0x255aa6df07540cb5d3d297f0d0d4d84cb52bc8e6':
      stateDiff:
        '0xe47d6725cb42fad50e2bcca95a936deecfe9b0963f0a9b966d5fd9653440541e': '0x0000000000000000000000000000000000000000000000000de0b6b3a7640000'
        '0xbc1592d9851e34b0d27915fc35ebd9187de87d9b5d81bc53a3ebb2fb05bdad3f': '0x0000000000000000000000000000000000000000000000000de0b6b3a7640000'
  is: '0x'
  says: an account that holds 1 RDN and approved it can open a funded channel here today
  for:
  - what
  - justification
  - notes
- id: deposit-needs-tokens
  call: '0xc1574fe0c36ebd7787e75302634917fd24e7ea90'
  data: '0x5989c283000000000000000000000000317b0b6b0e320368a3b5deedc58653aa0e342ac60000000000000000000000000000000000000000000000000de0b6b3a7640000'
  from: '0x9add95b696bbbbcab9846eff99b8fa432cbb7ae1'
  reverts: true
  says: without the tokens the same call is refused
  for:
  - what
  - justification
  - notes
- id: owner-live
  nonce: '0xc5075799c8d1e286bc7dc0f285668499ddb5286d'
  min: 226
  says: the owner has sent 226 transactions, so its key is live
  for:
  - action
  - notes
- id: any-message-ok
  call: '0xc1574fe0c36ebd7787e75302634917fd24e7ea90'
  data: '0x8df48935000000000000000000000000317b0b6b0e320368a3b5deedc58653aa0e342ac60000000000000000000000000000000000000000000000000000000000000005000000000000000000000000000000000000000000000000000000000000038400000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000041fa77334bb186856b4853da836c73884d0e70db00e84bd239f00e52b19a093aa063743b3ffdd18978fe6a17dc05cbf8f3ee3e69f14fd8c575c6e4c6f1831914051c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x317b0b6b0e320368a3b5deedc58653aa0e342ac6'
  override:
    '0xc1574fe0c36ebd7787e75302634917fd24e7ea90':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000002': '0x0000000000000000000000003333333333333333333333333333333333333333'
        '0xfdf78ed1c457086ca7c7db5ad01a30abf4b768103808b3267391ce1784e25289': '0x00000000000000050000000000000000000000000000000000000000000003e8'
        '0x1f099a0abf8a76741c2cb0568a6c6bfd7f8b142e58a694430ee5c87d11130f2f': '0x000000000196ebe000000000000000000000000000000000000000000000000a'
    '0x3333333333333333333333333333333333333333':
      code: '0x7ffb79856d4be6e4152983d8f934d820ec61c255bb7f1581914e7da0f335bdbf3360005260206000f3'
    '0x255aa6df07540cb5d3d297f0d0d4d84cb52bc8e6':
      code: '0x600160005260206000f3'
  is: '0x'
  says: with a message contract that returns the same hash for everything, the sender's signature over that hash is accepted
  for:
  - justification
  - evidence-2
  - notes
- id: any-message-refused
  call: '0xc1574fe0c36ebd7787e75302634917fd24e7ea90'
  data: '0x8df48935000000000000000000000000317b0b6b0e320368a3b5deedc58653aa0e342ac60000000000000000000000000000000000000000000000000000000000000005000000000000000000000000000000000000000000000000000000000000038400000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000041eca45db99b0a0d78cc2d57be40b542d31e7ffbb2c1a0474227874d89009627f329e4151d200781133e570d87b907b03b3e0570052b7ac7c4e4618641386aac8b1b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x317b0b6b0e320368a3b5deedc58653aa0e342ac6'
  override:
    '0xc1574fe0c36ebd7787e75302634917fd24e7ea90':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000002': '0x0000000000000000000000003333333333333333333333333333333333333333'
        '0xfdf78ed1c457086ca7c7db5ad01a30abf4b768103808b3267391ce1784e25289': '0x00000000000000050000000000000000000000000000000000000000000003e8'
        '0x1f099a0abf8a76741c2cb0568a6c6bfd7f8b142e58a694430ee5c87d11130f2f': '0x000000000196ebe000000000000000000000000000000000000000000000000a'
    '0x3333333333333333333333333333333333333333':
      code: '0x7ffb79856d4be6e4152983d8f934d820ec61c255bb7f1581914e7da0f335bdbf3360005260206000f3'
    '0x255aa6df07540cb5d3d297f0d0d4d84cb52bc8e6':
      code: '0x600160005260206000f3'
  reverts: true
  says: with that same message contract another key's signature is still refused, so the message contract does not decide who signed
  for:
  - justification
  - evidence-2
  - notes
- id: message-replaced
  call: '0xc1574fe0c36ebd7787e75302634917fd24e7ea90'
  data: '0x2d8cae0a000000000000000000000000255aa6df07540cb5d3d297f0d0d4d84cb52bc8e6'
  from: '0xc5075799c8d1e286bc7dc0f285668499ddb5286d'
  override:
    '0xc1574fe0c36ebd7787e75302634917fd24e7ea90':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000002': '0x0000000000000000000000003333333333333333333333333333333333333333'
  is: '0x'
  says: the owner can replace the message contract once it is set
  for:
  - evidence-2
  - notes
sources:
- who: "skylenet:T-01a28fa9-eef0-76d6-bec8-39032671af8b, Amazon Ergo"
  date: 2026-12-19
  by: ai-assisted
  verdict: reported
  rating: CRITICAL
reviews:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: run: the recovery is in its own code; with any message contract only the sender signature passes, so replacing it cannot fix the check; the receiver answers via uncooperativeClose; deposits work"
  claims: "a2b451716420b4b0efcfddb0a7ac34b5cf6b0d8c053453cfd85e3b68ffa85776"
related: []
---

## What happens

A receiver serves against rising balances its sender signs. The sender can start a close on a low one; the receiver's answer needs the sender's signature on a newer one. If the sender takes real code, the answer fails. Nothing can close today: the owner never set a contract the check needs.

## Evidence

- [uncooperativeClose](code/aadc8a77f42a683f78a35db88754196cde35357b4ddea6674b64b0d5a2754498.sol) recovers the sender's signature with ecrecover when the receiver answers; a test with another key is refused.
- [The contract](https://etherscan.io/address/0xc1574fe0c36ebd7787e75302634917fd24e7ea90) holds 0 RDN. The owner can set and replace the contract that builds the signed message, but the signature check is fixed in this contract's own code.

## Reviewer notes

### Mechanism

uncooperativeClose (0x8df48935) recovers the signer of a balance proof. When the receiver calls it, the channel settles on that balance at once; when the signer itself calls it, a challenge period starts. So a receiver answers a low close by calling it with a newer proof. cooperativeClose (0x1c6f609b) only works for the sender, with the receiver's closing signature. settle (0x5a8e9d66) pays after the challenge period. A sender whose account has real code can vouch for its own close, but the receiver's newer proof carries the sender's signature, which the sender's code gains by refusing; the receiver loses.

The hash that is signed comes from a separate contract (getter 0x6c9102a3), which is unset, so every close reverts until the owner sets it (0x2d8cae0a). The owner can set it and later replace it. It only returns the hash; this contract itself recovers the signer and uses that address to find the channel. So no replacement makes the receiver's answer pass once the sender recovers nothing (run with an ecrecover that returns nothing: refused). A replacement could at most refuse the sender's low close too, which would lock the receiver's payment instead. The owner, 0xc5075799, is one account key with 226 transactions sent. Deposits work without it: a holder of RDN can open a funded channel today (deposit-ok).

### Checks

- Header facts: this address alone, at block 26,660,000.
- Scan: not a row of review/ and no card or triage entry names it (tools/find.py).
- Ruled out: a fix by the owner: it can name a newer version and the message contract, but the recovery is fixed in the code.
- The two test closes run at the block with stand-in keys, a message contract that hashes its input, a channel of 1,000 and a token that accepts every transfer (answer-ok, answer-refused). The sender's cooperativeClose passes in the same setup and the receiver's reverts.
- Holdings: 0 RDN at the block; the token is not in the value list, so value is $0.

### History

- 2026-12-19: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-19: judged for discover task #3788.
- 2026-12-26: #3916: confirmed by another reader, who corrected the receiver's answer (uncooperativeClose, not cooperativeClose) and added that the contract was never set up for closing. Rated CRITICAL: no update path, and a receiver that relied on a signed balance loses.
- 2026-12-26: rated by its design, as the owner's census session ruled for unused contracts (#5330): value can still come in, so CRITICAL stands.
- 2026-12-26: CRITICAL, not HIGH: the owner can replace the message contract, but the signature check is in this contract's own code.
