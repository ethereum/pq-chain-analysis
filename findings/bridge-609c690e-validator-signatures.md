---
id: bridge-609c690e-validator-signatures
format: 2
title: Stopped Allbridge Core bridge pays out on two forgeable validator signatures
status: confirmed
severity: MEDIUM
justification: Two forged ECDSA keys would release pool funds; one owner key can point the bridge at a new messenger.
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x609c690e8f7d68a59885c9132e812eebdaaf0c9e"
  name: "Bridge"
  project: allbridge
  label:
  code: verified
  code_url: https://etherscan.io/address/0x609c690e8f7d68a59885c9132e812eebdaaf0c9e#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x01a494079dcb715f622340301463ce50cd69a4d0"
value:
  usd: 74
  whose: operator
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Keep swaps stopped, or move the bridge to a messenger that checks post-quantum signatures before refilling the pools.
evidence_level: source
checks:
- {"id": "primary", "source": "0x203e8785b4d4312c4152d0c42ba3fa8bd79086da", "file": "contracts/Messenger.sol", "line": 106, "has": "require(ecrecover(hashedMessage, uint8(v1v2 >> 8), r1, s1) == primaryValidator, \"Messenger: invalid primary\");", "says": "the messenger accepts a message only with an ECDSA signature of its primary validator", "for": ["what", "evidence-1", "justification"]}
- {"id": "secondary", "source": "0x203e8785b4d4312c4152d0c42ba3fa8bd79086da", "file": "contracts/Messenger.sol", "line": 107, "has": "require(secondaryValidators[ecrecover(hashedMessage, uint8(v1v2), r2, s2)], \"Messenger: invalid secondary\");", "says": "and an ECDSA signature of one listed secondary validator", "for": ["what", "evidence-1", "justification"]}
- {"id": "recorded", "source": "0x203e8785b4d4312c4152d0c42ba3fa8bd79086da", "file": "contracts/Messenger.sol", "line": 111, "has": "receivedMessages[message] = 1;", "says": "the messenger then records the message as received", "for": ["what", "notes"]}
- {"id": "slot", "storage": "0x609c690e8f7d68a59885c9132e812eebdaaf0c9e", "slot": 8, "is": "0x000000000000000000000000203e8785b4d4312c4152d0c42ba3fa8bd79086da", "says": "the bridge's Allbridge messenger is 0x203e8785", "for": ["evidence-1", "notes"]}
- {"id": "hasmsg", "source": "0x609c690e8f7d68a59885c9132e812eebdaaf0c9e", "file": "contracts/MessengerGateway.sol", "line": 77, "has": "return allbridgeMessenger.receivedMessages(message) != 0;", "says": "the bridge asks its Allbridge messenger whether a message was received", "for": ["what", "evidence-1"]}
- {"id": "nomsg", "source": "0x609c690e8f7d68a59885c9132e812eebdaaf0c9e", "file": "contracts/Bridge.sol", "line": 143, "has": "require(this.hasReceivedMessage(messageWithSender, messenger), \"Bridge: no message\");", "says": "receiveTokens pays only for a received message", "for": ["what", "evidence-1"]}
- {"id": "pay", "source": "0x609c690e8f7d68a59885c9132e812eebdaaf0c9e", "file": "contracts/Bridge.sol", "lines": [145, 150], "has": "uint receiveAmount = _receiveAndSwapFromVUsd(", "says": "receiveTokens then pays the recipient from the token's pool", "for": ["what"]}
- {"id": "canswap", "call": "0x609c690e8f7d68a59885c9132e812eebdaaf0c9e", "fn": "canSwap()(uint8)", "is": 0, "says": "swaps are stopped at the block, so receiveTokens reverts", "for": ["what", "evidence-2", "action"]}
- {"id": "start", "source": "0x609c690e8f7d68a59885c9132e812eebdaaf0c9e", "file": "contracts/Router.sol", "line": 112, "has": "function startSwap() external onlyOwner {", "says": "the owner can start swaps again", "for": ["evidence-2", "notes"]}
- {"id": "usdcpool", "call": "0x609c690e8f7d68a59885c9132e812eebdaaf0c9e", "fn": "pools(bytes32)(address)", "args": ["0x000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"], "is": "0xa7062bba94c91d565ae33b893ab5dfaf1fc57c4d", "says": "the USDC pool", "for": ["evidence-2"]}
- {"id": "usdtpool", "call": "0x609c690e8f7d68a59885c9132e812eebdaaf0c9e", "fn": "pools(bytes32)(address)", "args": ["0x000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec7"], "is": "0x7dbf07ad92ed4e26d5511b4f285508ebf174135d", "says": "the USDT pool", "for": ["evidence-2"]}
- {"id": "usdcbal", "call": "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48", "fn": "balanceOf(address)(uint256)", "args": ["0xa7062bba94c91d565ae33b893ab5dfaf1fc57c4d"], "is": 0, "says": "the USDC pool holds no USDC", "for": ["evidence-2", "what"]}
- {"id": "usdtbal", "call": "0xdac17f958d2ee523a2206206994597c13d831ec7", "fn": "balanceOf(address)(uint256)", "args": ["0x7dbf07ad92ed4e26d5511b4f285508ebf174135d"], "is": 0, "says": "the USDT pool holds no USDT", "for": ["evidence-2", "what"]}
- {"id": "setmsgr", "source": "0x609c690e8f7d68a59885c9132e812eebdaaf0c9e", "file": "contracts/MessengerGateway.sol", "line": 27, "has": "function setAllbridgeMessenger(Messenger allbridgeMessenger_) external onlyOwner {", "says": "the owner can point the bridge at another messenger", "for": ["evidence-3", "action", "justification"]}
- {"id": "setprim", "source": "0x203e8785b4d4312c4152d0c42ba3fa8bd79086da", "file": "contracts/Messenger.sol", "line": 126, "has": "function setPrimaryValidator(address value) external onlyOwner {", "says": "the messenger's owner can only replace validator addresses, still ECDSA keys", "for": ["notes"]}
- {"id": "owner", "call": "0x609c690e8f7d68a59885c9132e812eebdaaf0c9e", "fn": "owner()(address)", "is": "0x01a494079dcb715f622340301463ce50cd69a4d0", "says": "the bridge's owner", "for": ["evidence-3", "justification"]}
- {"id": "mowner", "call": "0x203e8785b4d4312c4152d0c42ba3fa8bd79086da", "fn": "owner()(address)", "is": "0x01a494079dcb715f622340301463ce50cd69a4d0", "says": "the messenger has the same owner", "for": ["notes"]}
- {"id": "eoa", "code": "0x01a494079dcb715f622340301463ce50cd69a4d0", "is": "empty", "says": "the owner is one account with no code", "for": ["evidence-3", "justification"]}
- {"id": "gasfees", "source": "0x609c690e8f7d68a59885c9132e812eebdaaf0c9e", "file": "contracts/Bridge.sol", "line": 193, "has": "function withdrawGasTokens(uint amount) external override onlyOwner {", "says": "the ETH the bridge holds is messaging fees its owner withdraws", "for": ["whose"]}
- {"id": "team", "source": "0x609c690e8f7d68a59885c9132e812eebdaaf0c9e", "file": "contracts/Messenger.sol", "line": 11, "has": "This contract implements the Allbridge messenger cross-chain communication protocol.", "says": "the verified source names Allbridge", "for": ["project"]}
sources:
- who: "skylenet:T-01a261d8-b065-7686-84b2-a0cefe093544"
  date: 2026-12-10
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a257ba-645f, Claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Messenger.receiveMessage requires ecrecover of the primary and a listed secondary validator (Messenger.sol 106-107); Bridge pays only on a received message (Bridge.sol 143); swaps stopped, pools empty, one EOA owner can set the messenger"
  claims: "88168c691764147e7006a8adee79102a8f4becc861edd9bfa9be583842545423"
- who: "CPerezz:01a257fe, Claude (Anthropic)"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Messenger.sol 106-107 require two ecrecover signers, Bridge.sol 143 pays only on a received message, canSwap is 0 (whenCanSwap on receiveTokens, Router.sol 56), owner EOA can startSwap."
  claims: "9f0c0cc09ead5166a81a1590e3f46425ec4579cca3130b7e94aa5950f11c4b48"
related: []
---

## What happens

Allbridge Core's Ethereum bridge pays a transfer out of its pools once its messenger accepts the message, which takes ECDSA signatures from the primary validator and a listed secondary one. A quantum computer could forge both keys. Swaps are stopped; the USDC and USDT pools are empty.

## Evidence

- The [messenger](https://etherscan.io/address/0x203e8785b4d4312c4152d0c42ba3fa8bd79086da#code) accepts a message on two ecrecover checks, and the [bridge](https://etherscan.io/address/0x609c690e8f7d68a59885c9132e812eebdaaf0c9e#code) pays only for a message it accepted.
- Swaps are stopped and the [USDC pool](https://etherscan.io/address/0xa7062bba94c91d565ae33b893ab5dfaf1fc57c4d) and [USDT pool](https://etherscan.io/address/0x7dbf07ad92ed4e26d5511b4f285508ebf174135d) hold nothing; the owner can start swaps again.
- The [owner](https://etherscan.io/address/0x01a494079dcb715f622340301463ce50cd69a4d0), one account with no code, can point the bridge at a different messenger.

## Reviewer notes

### Mechanism

receiveTokens (Bridge.sol 124-158) is open to anyone while canSwap is 1. It hashes the transfer with the source bridge, marks it processed, and requires hasReceivedMessage for the chosen protocol (MessengerGateway 75-83). For the Allbridge protocol that reads receivedMessages on the messenger 0x203e8785 (slot 8, the first of the two messenger fields declared in MessengerGateway; slot 9 holds the Wormhole messenger). Messenger.receiveMessage (97-112) records a message once ecrecover returns the primary validator and a listed secondary validator. The bridge then swaps the virtual amount out of the token's pool to the recipient. The owner can stop and start swaps, add pools and replace either messenger; the messenger's owner, the same account, can replace validator addresses only. A post-quantum fix is a new messenger contract set by the owner: MEDIUM.

### Checks

- eth_getCode at block 26,590,000: 10,784 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,590,000: 0x01a494079dcb715f622340301463ce50cd69a4d0
- Sourcify/Blockscout for 0x609c690e8f7d68a59885c9132e812eebdaaf0c9e: verified, name Bridge
- value at block 26,590,000: 0.05 ETH + 1 priced token = $74
- canSwap() is 0: receiveTokens reverts until startSwap. The USDC and USDT pools hold none of their tokens; other pools not listed by the team's docs were not read.
- The Wormhole messenger in slot 9 (0x4074ab30, unverified) is a second path; Wormhole guardians are carded elsewhere and are not this card's claim.
- Ruled out: the team's docs mark these contracts deprecated after a July 2026 incident; nothing here depends on that incident.

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: judgment written for issue #1435; proposed MEDIUM.
- 2026-12-10: confirmed for #1502 (parithosh:01a257ba-645f); swaps stopped and pools empty read again at the block; MEDIUM kept.
