Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797782353;
	b=u5oFaN1GvuSk5ipLLU/eHAD1DfHF2vsqqjlZvMi4dbcaTBMhyEO/yAPEfJhyJ/ZmRCG6
	 qm9HOhnDPgfGyKsU06hijHV5nYAaIS1tbIa3jfBNg4l2OeGLr1WgIaZX+rq8Wbv7AxdsY
	 RIToG1PMqhFXHYnJvwX8KcI7d0TjbiFw5SmV6N8CyoAw9nZd1W4pWAOrH/grXxHtilKOA
	 nDAjlXnsoof9P3S3mljhOaazNtsfcvI+c1w4oWZ4LYNGoZik9VMHFKigWtbKyHvX8ukRx
	 xlCGHUORE3WKpMYfDIxlLfkIPYAQ0t6ITXk9/Ix8+4JN/fa3w6oGh2O5PG9QYlunEZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797782353;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=lqpeivwIF//um4AUluyxDKFLqpquSjP4FlmyzvatEfY=;
	b=fNIl/oqe5D2SVVUnxNhsTFdrkwpyLUl79uvdoZZ/jbJxKtQ1A6/IAz7b2A4gPQzWJetv
	 OjiMmEI3h7P0iWqPRsShqBD9KyQhnIJWZBtqsbLwVVNokf7HY8TgeJAXQUORf8iVhcPNJ
	 eSiVvsp43W1OcatjFVpmzGOV7LEFQjVuEOc7kgDLTImJjeD3kez05eITK6fZDtopg43c+
	 x6AMH4iz6UvoCL++V+oHz0jeYlwAc52amda4vj42cxT9veh8RGdTNGse0E3pBe7dF4IFa
	 teDcg0tIPA97zvVDW8lveE5BPfy1ynicxiXqAwRPvsXl0j4Cjnp4cyMHeHiKQcPhldA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M2P5+4uo;
	arc=none smtp.remote-ip=209.85.222.181
Received: from mail-qk1-f181.google.com (mail-qk1-f181.google.com [209.85.222.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A7BC606A325
	for <sashiko-reviews@lists.linux.dev>; Sun, 20 Dec 2026 15:59:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A7BC606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M2P5+4uo
Received: by mail-qk1-f181.google.com with SMTP id af79cd13be357-930c0f9c1b1so501598085a.1
        for <sashiko-reviews@lists.linux.dev>; Sun, 20 Dec 2026 07:59:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797782351; x=1798387151; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lqpeivwIF//um4AUluyxDKFLqpquSjP4FlmyzvatEfY=;
        b=M2P5+4uoCOeP56O0iRg+n3F2TnVQOsExFgtBrASHBJZQ1MmPIMrT/JDxvk4aXYHS+6
         THX/GYPg4JlAMc/MWm8SJm6Yrb5HH/fnCK+vjfuiE02t79YI9x9iWYF2k/GSiycNTT/9
         KSPRMWUzGVJp+wwuukfHKRUEBVYCaAfrIB1axFOJYlAIsXWPik6eDLzAQ/1rDmJ4V/aG
         +FWyJKDIqUAvYh4Y3gTBpb2B4/9qVUeRNxmEqoJhrwkx1HfZ9TjDMdHdSE44UpW6fCQr
         o2VteE/8E9I4WtCEm9naW13wZDADktmIJfNughg2OUmMDsIOzYLsxyebEx+X9NqF3AcB
         Rtww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797782351; x=1798387151;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=lqpeivwIF//um4AUluyxDKFLqpquSjP4FlmyzvatEfY=;
        b=mHGOv8I5GTxEJNaCsgcG30BfPYCe2UJD0pUemB/5SSAcC6NioNpI50+O8UZrMFSPvD
         C5LRB75h9TsNrGr1hqLnPv1MHhb/u/XCXT7OkefbsjGeAw0AR3KYEsyAS3S6zMDwGTjO
         CCrunH2qNcPAB2TtbUikCzX+6OkW98S0/PlNOOwa2eM9QmCvupaFEmPFU8LRKy3epWm2
         U0DOaFrR3lTAiletQmT9wYrjTDWoiNQyTNIeFiVJgcY8cuN9wKgRI/4meFqaeJ+B8Du2
         nAlZ0Q5MBkCT0o1iPpH3VWyCw5gNkDZM0IYX6EeDiOAWcmNCVG9tIi62kGfYLNYOLH4G
         VKEg==
X-Forwarded-Encrypted: i=1; AL+hErF7vDHQl3uW4Ut+9FtqgAQpadF4HPTH2L4jxnK7WXAjtsGQqzJprbWk+vKZlGshpn9ihHgmijattCKXPb+pHpg=@lists.linux.dev
X-Gm-Message-State: AB4q+uFoHp775jGSGeO3g4pqJClu5/kc07EqgPCK+WCNWeW6/Ka1xaLL
	ZToaFla8yw2I4sNcnuvd4KBx3olAHFyNxmSXUXFMEM+A+XCSjUD+yowz
X-Gm-Gg: AZFdTZe+lR58/PjkueFbsCXsEWOcpUWOJJwbSWjy6rUWea7g2UBVaw46t34UE8/X4Aa
	dJkkgB6vUNPet04E1NgOSs4mfgiy57GvFJHABRpHp36uXaIsC6OeMM7HWUVmlKH0hUsvcLcdMC2
	akAlB7dWNJTFtEyADlocnYI9TNypEWl/w0HmMkEZtfBJxi9+k1WifzCSPEVIepqWBcpMT0+wI2H
	lLX1kE5jjJXhS6Y27TUVX+vfZ7thGl+ZKFPXs4nNod+0jHTjA3UuViW+rVNPGnC2/YC8rFQFiHN
	1Y1KusqltSGPbxdZyJEVEsCXx8xh5OT7ovpKF1bBNVFFltp5tnVp71nrD5dsDKw0j6L8MTnL03a
	WejKt0eeZKqpNP7p617mbCY5y+SVle7dkbC/PfrbY0L5RkTZCXUuIsQUvLBw6EvpsWQHF4rbw2v
	E3BpRl/oQYG2fJppXaOGue1whqsJk7ps2Tr1w4QToc32d5avN3xG9k3h0JHpLDdQo3ZAJgIzAe4
	o4C+iw2k0WqJzQT76D0HNGXAKfoiZwg2Q6NjQAjQewqzeAVN8kyb1Celf9CWA0/f/Yyydmv+GLF
	vSKw+0WqJCdnhIirgVdelNCnzRd6HzyQMPlhDfGNL+fQi1Cka7xiSWxiCM4RJhnieuhQPuK9jJ2
	EXpEGUgO5JQ==
X-Received: by 2002:a05:620a:5391:20b0:94c:9152:66c2 with SMTP id af79cd13be357-951de76c26cmr580208785a.57.1797782351322;
        Sun, 20 Dec 2026 07:59:11 -0800 (PST)
Received: from [127.0.1.1] ([2600:4040:5e20:f100:fdcc:ae49:a074:6f72])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df522e35sm361478985a.24.2026.12.20.07.59.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 07:59:10 -0800 (PST)
From: "Adam W. Willis" <return.of.octobot@gmail.com>
To: Thinh Nguyen <Thinh.Nguyen@synopsys.com>
Cc: linux-usb@vger.kernel.org,
	gregkh@linuxfoundation.org,
	konradybcio@kernel.org,
	sashiko-reviews@lists.linux.dev
Subject: Re: [PATCH v2] usb: dwc3: gadget: Don't let error recovery race with suspend
Date: Sun, 20 Dec 2026 10:59:04 -0500
Message-ID: <20261220155904.546259-1-return.of.octobot@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <ayXH88Zg_cQZXG-z@vbox>
References: <20261214004703.2160692-1-return.of.octobot@gmail.com> <sashiko-outbox-267555@kernel.org> <20261214012104.2171729-1-return.of.octobot@gmail.com> <ayXH88Zg_cQZXG-z@vbox>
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

On Sat, Dec 19, 2026 at 01:04:47AM +0000, Thinh Nguyen wrote:
> Please hold off on v3. I think the whole recovery flow needs rework
> rather than more locking. Could you give the diff below a try with your
> setup on top of Greg's usb-testing?

Tested, with one caveat: the phone can't boot usb-testing, so I ported the
diff to its 6.12.122 kernel (with Google's out-of-tree dwc3-google glue) in
place of my patch. Two hunks needed their context adjusted; the changed
lines are yours.

Same test as before: USB data toggled off and on through the role switch,
with adb traffic both ways and CPU load. 75 cycles, 10 of which hit the End
Transfer timeout. No reset, and the gadget enumerated normally after every
one of them. All ten look like this:

  [ 7179.883237] dwc3-google a200000.usb3: _dwc3_google_set_role none
  [ 7179.885496] dwc3 a210000.dwc3: end transfer failed: -110
  [ 7179.888649] dwc3 a210000.dwc3: end transfer failed: -110
  [ 7183.241460] dwc3 a210000.dwc3: Unable to recover the controller
  [ 7183.288930] google_usb_phy a1ba000.usb_phy: Google PHY teardown
  [ 7183.289740] dwc3-google a200000.usb3: Disabling USB top power

So the controller stays powered until the work is done, and a failed
recovery no longer leaves the gadget dead. That covers both failures I
reported.

Two observations:

- The work ran in all ten cases, so on this path the timeout is raised
  outside the window where stopping is set. Each one still spends about
  3.35 s polling DSTS.DEVCTRLHLT with the host gone before it gives up.

- The phone's screen was off this time, so it also entered system suspend
  in many of the data-off windows, once 2.8 s after a timeout while the
  recovery was still running. No problems there. It is also why the run
  ended at 75 of the planned 150 cycles: my test loop stalls while the
  phone is suspended, and the host side gave up waiting.

I can rerun this or test a follow-up if that helps.

Thanks,
Adam

