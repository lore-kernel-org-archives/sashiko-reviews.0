Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.31
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798283832;
	b=2iG3W/kszW5IRKQ32Wx/iSA2/Pp1+yuaQ18xm4ZjR+0UjGyP3C2mFgxZdjlK1hmSOxyJ
	 0yEZ1dziBdl8zWRnAnLPVSuQAmMtFAxinf0A+9WiLi8fuSmz/2OrO0d8g6Q2VQSAPjXbB
	 YthGMYGg3uGug67MsRJmJN59cVqwMqUHz4RrZn0syKYWdBgOJm9RKVHwphqZAso6I5IUV
	 O8udffcXRqK0L5w1NW0J7ovizX0XSkaiqV50laOVWlzQpsZgEhmK5PtA5GLl29z4RyEHo
	 N/inrTF7DDeXB067rGOt+aj7gghucyb/RpxT3I3zi85fGuhkhI+q3G59ucsDByZobrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798283832;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=LC9AhLMn+YSadjefXMqzNOSwQQZcRE8paLF2NW1Hnl4=;
	b=PnKvfihMHYqeaXAVHcHiRW+X/gERAPQk+1Iz95K+qjLiPuF/BDIaoCRVnS2QYx6AxCfJ
	 qHiFsDKi5dlAIQnH18FdAELKwLCVFVc2d/HHx+9pcAJPmF85lA75Rg0vAqPv9J1OvtFVZ
	 XGI1ndDQ4I50bY7j5vH1aC1/qEVxA35xOE9cWUSpWCXJvreINS8u0XGGQefPS91c/pbb5
	 2Ad7Idj6l8qVq5pVRcVkQh+EmZD3xJ/jizQsuWd+qhBcZWCgDbbAPKGN3d9k+M+CSujZ+
	 zONoOHYLPy2UIlZWLLcgi/OOaIsKXeSZaw+HkC6P0hH3K7PzVfnoGqBg7Fq7raYl9AA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=afRAIxay;
	arc=none smtp.remote-ip=95.215.58.31
Received: from out-31.mta1.migadu.com (out-31.mta1.migadu.com [95.215.58.31])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61F12606A31F
	for <sashiko-reviews@lists.linux.dev>; Sat, 26 Dec 2026 11:17:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 61F12606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=afRAIxay
X-Envelope-To: sashiko-reviews@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=M30tvCGTp1R7EpCKYfiUzJ1fBfQSyyWi3bktWVfmgH0=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798283829; v=1; x=1798888629;
 b=afRAIxayeyRW7A3iP2CsEGLoKMc8QzkOBboxT+834+8k2gsdK1EDv8Y2cjuqabsKYxhTFp4Z
 Xe5e8ewwOtBXbU//oj2mSchl/Z8nV+miG0rsFoPNrjMCk25odmmCg64/zKbu0xTCkrAB79pZzr8
 ElvZL7lFzvT2YlV6KxgOmAiA=
X-Envelope-To: sashiko-reviews@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id 26e6f5e9266545a6;
	Sat, 26 Dec 2026 11:17:09 +0000
X-Mizu-Trace-ID: 26e6f5e9266545a6
X-Migadu-Flow: FLOW_OUT
From: George Guo <dongtai.guo@linux.dev>
To: sashiko-reviews@lists.linux.dev
Cc: jpoimboe@kernel.org,
	puranjay@kernel.org,
	peterz@infradead.org,
	joe.lawrence@redhat.com,
	song@kernel.org,
	mbenes@kernel.org,
	guodongtai@kylinos.cn,
	live-patching@vger.kernel.org
Subject: Re: [PATCH v2 4/5] objtool/klp: Add test for mixed arm64 BTI offsets
Date: Sat, 26 Dec 2026 03:17:00 -0800
Message-ID: <20261226111700.188002-1-dongtai.guo@linux.dev>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <sashiko-outbox-280506@kernel.org>
References: <sashiko-outbox-280506@kernel.org>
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

On Sun, Dec 20, 2026 at 04:04:41PM +0000, sashiko-bot@kernel.org wrote:
> Should this awk check also match field $6 (the addend sign), as the input
> relocation check earlier in the script does?

Yes.  v3 matches "caller + 4" and "helper + 0" against all three
fields.

Thanks,
George
