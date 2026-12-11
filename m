Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=52.26.1.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797015964;
	b=a1s65+HzQbUC/C8ZB7gozeIoQXZT8KybfmCpHtLOAcG+FMa99+ImltClTxCgFFPpScoS
	 H1jtD6Ld8gTLs7soGeek2egLwvGlSGwOAM7nXwbQeuHMTsfg2CtAqASnBpa9ogsjawoM8
	 OhnxRWEbHBl14tyoSBYH1qKex+cvth47rM5EEx9KNDVwHxiCdfy4GygDjoUXwcXgNwflX
	 BMBuXVrsd37KsHUmdaA8NDA7qjiTePRZ+BWkThbW36JtV+V9LcEgCV0rp5ZMT+MnPnfV9
	 wNZDS7bIs6mz5VOWQZKZXTmq0y6EcEAVgNW3mvIPi+LnONz1uGJSDJagxT7sqgGAIJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797015964;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Received:X-Farcaster-Flow-ID:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=N9ex26cjI/5mRojgufn80I+igKawlRwQ8Yghu9i8KqE=;
	b=SZzC6Pt4jXHrzv/giMQ1aHeeBSdRxRKvCl+yRsDlUQtoNHjSY/UnTFiEFuSgWsiv/ejh
	 5xVGBX2eprcDurbcM7IvrKTMj0rsbXvd2pNUtm6CpEvrxh1/UuACxt53L7sd4RLC/9kqd
	 6BHOGU96t9z3LuNhRCVsA1W0mxNA6hqn/hEOs7gwPMeVasFLGHDSKToIi/t7v/3JJENC+
	 nYSYeOmUH1DsO3XHKy0sNMK3Uf5A6MIDU8rVbwWl9Gy7XRF0rZKs04uBv0S/NtAMGtRe0
	 ztqqcy5fJ3isY3RqScW21sR1ygBpCRR/p2B1oLo+rqPEsNCz500batDxsFFOTKbGdVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amazon.com;
	spf=pass smtp.mailfrom=amazon.com;
	dkim=pass header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b="f2P/CuBE";
	arc=none smtp.remote-ip=52.26.1.71
Received: from pdx-out-006.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-006.esa.us-west-2.outbound.mail-perimeter.amazon.com [52.26.1.71])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3675D606A31A
	for <sashiko-reviews@lists.linux.dev>; Fri, 11 Dec 2026 19:06:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3675D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amazon.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazon.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=f2P/CuBE
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
  t=1797015964; x=1828551964;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=N9ex26cjI/5mRojgufn80I+igKawlRwQ8Yghu9i8KqE=;
  b=f2P/CuBE9/kkz60PfjCNL/IRe5gW6hyuNST/lZvk5JldUShR9i+FxIGv
   dOSHvodeIEItd9VuDnxPPe5Xq+uKxdPTmoPXsP4f6CREzQTFIZKx9TNev
   btYKefehJhP65ZQa+DTiobnwR6CLevP+v3S/YzfLfM+PAIXTVUErfR/t6
   Mao1tatcER5K6Sat5hiJAS01+99fJd9/0dz3hznJVwh6lpdeL5gV+3aJW
   yMh2+HkLXik/C3e9+SE3IYv9LbuJjmhWSeFrcmhNa86WI9KtwMWq8GjW8
   5b2mZXY+ZNdZrpX9eIc0Ohngb1d/GoKHab15xmY7II/OXwyULM6TeBSCx
   Q==;
X-CSE-ConnectionGUID: yGwsjGrGR9elERwWRXKC4Q==
X-CSE-MsgGUID: ELgpi7DRSPGXo06bqSh1Qw==
X-IronPort-AV: E=Sophos;i="6.29,94,1794873600"; 
   d="scan'208";a="36755344"
Received: from ip-10-5-6-203.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.6.203])
  by internal-pdx-out-006.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 19:06:03 +0000
Received: from EX19MTAUWC002.ant.amazon.com [205.251.233.51:30412]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.41.20:2525] with esmtp (Farcaster)
 id ee42e471-8336-4192-8748-a3bb893ac83f; Fri, 11 Dec 2026 19:06:03 +0000 (UTC)
X-Farcaster-Flow-ID: ee42e471-8336-4192-8748-a3bb893ac83f
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWC002.ant.amazon.com (10.250.64.143) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Fri, 11 Dec 2026 19:06:03 +0000
Received: from dev-dsk-hagan-1f-c6b5e25f.us-east-1.amazon.com (172.19.159.5)
 by EX19D001UWA001.ant.amazon.com (10.13.138.214) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Fri, 11 Dec 2026 19:06:02 +0000
From: "Craig I. Hagan" <hagan@amazon.com>
To: <sashiko-reviews@lists.linux.dev>
CC: <intel-wired-lan@lists.osuosl.org>, <anthony.l.nguyen@intel.com>,
	<przemyslaw.kitszel@intel.com>, <vitaly.lifshits@intel.com>,
	<dima.ruinskiy@intel.com>, <hagan@amazon.com>
Subject: Re: [PATCH iwl-net] e1000e: fix link stuck at 10 Mb/s after DMoff exit
Date: Fri, 11 Dec 2026 19:05:57 +0000
Message-ID: <20261211190557.24688-1-hagan@amazon.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <sashiko-outbox-226237@kernel.org>
References: <20261119221548.10466-1-hagan@amazon.com> <sashiko-outbox-226237@kernel.org>
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: EX19D031UWC003.ant.amazon.com (10.13.139.252) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)

On Fri, 20 Nov 2026 22:15:58 +0000, sashiko-bot@kernel.org wrote:
> [Severity: High]
> This problem wasn't introduced by this patch, but can unlocked updates to
> adapter->flags in e1000_intr_msi() and e1000_watchdog_task() cause a data
> race [1]?
[...]
> [1] https://sashiko.dev/#/bug/linux-63b75aa0-7ff8-4f26-8fdb-d0ecb891cbfa

Sashiko, 

Apologies for the delay. The two writes in that condition are both under
FLAG_RX_NEEDS_RESTART, which only e1000_es2_info (80003ES2LAN) sets.
On I219 the interrupt handlers do not write adapter->flags and
e1000e_enable_receives() does not clear FLAG_RESTART_NOW, so it cannot
occur on the hardware this patch is for. This patch adds mac.dmoff_at_lsc
and does not touch adapter->flags.

For 80003ES2LAN, one way to address this may be to move the flag into
adapter->state, which is already updated with atomic bitops, as in the
diff below. e1000e_enable_receives() clears the bit before it re-enables
receives, so an interrupt that lands in between leaves the bit set and the
watchdog still schedules the reset.

Unfortunately, I can't test this. The only hardware I have is I219,
where these paths don't run. Someone who can test it on an
80003ES2LAN should take it from here, unless people are willing
to risk a compile only change. I am happy to coordinate if someone
has the ability to test.

Craig

--- a/drivers/net/ethernet/intel/e1000e/e1000.h
+++ b/drivers/net/ethernet/intel/e1000e/e1000.h
@@ -445,7 +445,6 @@ s32 e1000e_get_base_timinca(struct e1000_adapter *adapter, u32 *timinca);
 #define FLAG_MSI_ENABLED                  BIT(27)
 /* reserved BIT(28) */
 #define FLAG_TSO_FORCE                    BIT(29)
-#define FLAG_RESTART_NOW                  BIT(30)
 #define FLAG_MSI_TEST_FAILED              BIT(31)
 
 #define FLAG2_CRC_STRIPPING               BIT(0)
@@ -478,7 +477,8 @@ enum e1000_state_t {
 	__E1000_TESTING,
 	__E1000_RESETTING,
 	__E1000_ACCESS_SHARED_RESOURCE,
-	__E1000_DOWN
+	__E1000_DOWN,
+	__E1000_RESTART_NOW
 };
 
 enum latency_range {
--- a/drivers/net/ethernet/intel/e1000e/netdev.c
+++ b/drivers/net/ethernet/intel/e1000e/netdev.c
@@ -1817,7 +1817,7 @@ static irqreturn_t e1000_intr_msi(int __always_unused irq, void *data)
 			u32 rctl = er32(RCTL);
 
 			ew32(RCTL, rctl & ~E1000_RCTL_EN);
-			adapter->flags |= FLAG_RESTART_NOW;
+			set_bit(__E1000_RESTART_NOW, &adapter->state);
 		}
 		/* guard against interrupt when we're going down */
 		if (!test_bit(__E1000_DOWN, &adapter->state))
@@ -1896,7 +1896,7 @@ static irqreturn_t e1000_intr(int __always_unused irq, void *data)
 			/* disable receives */
 			rctl = er32(RCTL);
 			ew32(RCTL, rctl & ~E1000_RCTL_EN);
-			adapter->flags |= FLAG_RESTART_NOW;
+			set_bit(__E1000_RESTART_NOW, &adapter->state);
 		}
 		/* guard against interrupt when we're going down */
 		if (!test_bit(__E1000_DOWN, &adapter->state))
@@ -3233,7 +3233,7 @@ static void e1000_setup_rctl(struct e1000_adapter *adapter)
 
 	ew32(RCTL, rctl);
 	/* just started the receive unit, no need to restart */
-	adapter->flags &= ~FLAG_RESTART_NOW;
+	clear_bit(__E1000_RESTART_NOW, &adapter->state);
 }
 
 /**
@@ -5235,12 +5235,11 @@ static void e1000e_enable_receives(struct e1000_adapter *adapter)
 {
 	/* make sure the receive unit is started */
 	if ((adapter->flags & FLAG_RX_NEEDS_RESTART) &&
-	    (adapter->flags & FLAG_RESTART_NOW)) {
+	    test_and_clear_bit(__E1000_RESTART_NOW, &adapter->state)) {
 		struct e1000_hw *hw = &adapter->hw;
 		u32 rctl = er32(RCTL);
 
 		ew32(RCTL, rctl | E1000_RCTL_EN);
-		adapter->flags &= ~FLAG_RESTART_NOW;
 	}
 }
 
@@ -5327,7 +5326,8 @@ static void e1000_watchdog_task(struct work_struct *work)
 
 					/* MAC exited DMoff; do a full reset. */
 					if (!(pcim_state & E1000_STATUS_PCIM_STATE)) {
-						adapter->flags |= FLAG_RESTART_NOW;
+						set_bit(__E1000_RESTART_NOW,
+							&adapter->state);
 						goto link_up;
 					}
 				}
@@ -5425,7 +5425,7 @@ static void e1000_watchdog_task(struct work_struct *work)
 			 * the Rx packet buffer.
 			 */
 			if (adapter->flags & FLAG_RX_NEEDS_RESTART)
-				adapter->flags |= FLAG_RESTART_NOW;
+				set_bit(__E1000_RESTART_NOW, &adapter->state);
 			else
 				pm_schedule_suspend(netdev->dev.parent,
 						    LINK_TIMEOUT);
@@ -5453,10 +5453,10 @@ link_up:
 	 */
 	if (!netif_carrier_ok(netdev) &&
 	    (e1000_desc_unused(tx_ring) + 1 < tx_ring->count))
-		adapter->flags |= FLAG_RESTART_NOW;
+		set_bit(__E1000_RESTART_NOW, &adapter->state);
 
 	/* If reset is necessary, do it outside of interrupt context. */
-	if (adapter->flags & FLAG_RESTART_NOW) {
+	if (test_bit(__E1000_RESTART_NOW, &adapter->state)) {
 		schedule_work(&adapter->reset_task);
 		/* return immediately since reset is imminent */
 		return;
@@ -6056,7 +6056,7 @@ static void e1000_reset_task(struct work_struct *work)
 		return;
 	}
 
-	if (!(adapter->flags & FLAG_RESTART_NOW)) {
+	if (!test_bit(__E1000_RESTART_NOW, &adapter->state)) {
 		e1000e_dump(adapter);
 		e_err("Reset adapter unexpectedly\n");
 	}
