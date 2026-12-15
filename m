Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=180.76.5.236
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797327017;
	b=cMVDPnXH3DHq1K7g3Ruv5c9D8xVDT+ryc3Y/MgGsy+2HCXsQzbuaPzTyKcPMgNLL/gOY
	 fXSt/44dfztMF19qSXXwVvScDylZ+yP9WkrBRwwrNU/xLrZD2Ger6KBNZ4uhDXyILNJK/
	 KJLFpK+pnXJrMr+/IXbzD2sMWN+F2Irs6ptlth9X9Fh3OhvMCZa2+sbdujqDNBtBKH6zX
	 jRJeqczi4FOnb/XMWjh8XQjqiRO+QAaA2JpqBzuLVNhsJxs7dqqI0VxIgQwCeOeXd6GK9
	 atZCbHbrsIJTlJBtnhyWXSk3feo2RYYtcpq/xGrHZhjy8ds+QsFyRXCkLn4WMc/iQKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797327017;
	h=DMARC-Filter:X-MD-Sfrom:X-MD-SrcIP:From:To:CC:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy:DKIM-Signature;
	bh=Q20NgBIp8kxYa6oNEo3TEEJPhTUb9/tExVhnWZpB2xE=;
	b=zvelGg833R1WKwxLGlW+ElZwLyWYTiMAaoNneNmC8CeECta1yh0ZqI/8MxZCiv2VviT+
	 ZWAZCxJ5zlJaZZLrfMzzmzutzphKz2CbNyNa3f7yyz3AHPq0YLOzW7Gjx5vCHg2XKk+72
	 39DhT9asyKH1LivBtreB5w8yy8bl4Xbjc5qxqkbCVbxLQ3s8K16h4au8EyY7QbBsYppt5
	 9U586aIicE2FZkHZOeflNWyH5p1La+QTgqxcbKUNpJy+LmHWjVT+zWpt9LkIuto3QUymH
	 Bc8MV00j0rlCOoPZt1y1tfTbew25QO+wUZ4ja6ZFbjq7dWshkNqWBWwLnU9Dn7QNfyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baidu.com;
	spf=pass smtp.mailfrom=baidu.com;
	dkim=pass header.d=baidu.com header.i=@baidu.com header.a=rsa-sha256 header.s=selector1 header.b=gMFGdFAh;
	arc=none smtp.remote-ip=180.76.5.236
Received: from outbound.baidu.com (outbound.baidu.com [180.76.5.236])
	by smtp.subspace.kernel.org (Postfix) with SMTP id 7B65B606A321
	for <sashiko-reviews@lists.linux.dev>; Tue, 15 Dec 2026 09:30:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B65B606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=baidu.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baidu.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=baidu.com header.i=@baidu.com header.a=rsa-sha256 header.s=selector1 header.b=gMFGdFAh
X-MD-Sfrom: zhangyili01@baidu.com
X-MD-SrcIP: 172.31.51.15
From: Yili Zhang <zhangyili01@baidu.com>
To: <sashiko-bot@kernel.org>
CC: <linux-security-module@vger.kernel.org>, <sashiko-reviews@lists.linux.dev>
Subject: Re: [PATCH] apparmor: fix out of bounds read in unix mediation for short addresses
Date: Tue, 15 Dec 2026 17:29:58 +0800
Message-ID: <20261215092958.84504-1-zhangyili01@baidu.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <sashiko-outbox-270096@kernel.org>
References: <sashiko-outbox-270096@kernel.org>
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
X-ClientProxiedBy: bjkjy-exc8.internal.baidu.com (172.31.50.52) To
 BJKJY-Exc19.internal.baidu.com (172.31.51.15)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=baidu.com;
	s=selector1; t=1797327007;
	bh=Q20NgBIp8kxYa6oNEo3TEEJPhTUb9/tExVhnWZpB2xE=;
	h=From:To:CC:Subject:Date:Message-ID:Content-Type;
	b=gMFGdFAhRhbzJJjjVv5HEijEf/vux6Odq7trT5cbBItf+TVwBroTd5dJy2ZI9ooOo
	 4ZO9+aAN8E3W8DUGvGfCPTu1iKswFz1g7qVoOjuq55W0wzzUaPDILamQDYeT+6NMDX
	 dsJcTtt3PqTYAwqjb8Tv5gs1U8epu3GmqmrFNKPox6mx5k0T+pOngF3CTW0V7sSBEp
	 fC535BA8+SYVCotS1ndbs+yQPc/6G+QZH2b2RTUEYr3xAZXVFr+Fysqblk1g6myTvW
	 9IxL3DoAR0Wfz1L+0EB1G3OATCGIRYz4h4Xs+X2C8NZRpRBNsxblSTTh/bOp2SYkUi
	 SsysXjdgPrpMA==

Sorry for missing that upstream already handles this. The issue should only
occur on Ubuntu 24.04 with the noble 6.8 kernel - I can still reproduce
the bug on 6.8.0-149-generic. 

Please disregard this patch.
