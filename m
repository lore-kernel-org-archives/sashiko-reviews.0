Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=13.77.154.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798699057;
	b=qJfRjKzCpY6kAKkCS8fxr2HIiYnmCwjtIhWo3miSZDH+nJfJQrfR0soFx8erxT7Z4G86
	 o/pQ/2z77sjhbfO4qVnmzjWxvxCqsJ4fIHbr2Ra2C3tIXei3i1AKeLYNFm/LZlTnH2nad
	 +fmvzbDQic/Qay1m59uZQ1NMeiW2SKVv6zER+R9HJo4fywTMN1ezRqtFluw2A6NnAvBUB
	 i6ghf7XLNyy1z9KWTBlBz7Kbf7uIOHM9cNuWG9mYtYYCYO5QQ4G4VzezZGNEfJipkLcpQ
	 RA/Y2nc/QG6+ZGBeNNN8vb7OhHTuJh26259cXID0ATvlh/ZMH4EivJELlf7gS3i8BQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798699057;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Spam-Status:X-Spam-Checker-Version;
	bh=TBRmz24ZM/PfFyKWLD1+HZA1sIDVCaJuP2432HrnAUs=;
	b=hfJvCNm1+9IiWjejC3508HWlQqb+g1TGoJZ0BstCxZAGCu/4CJyLMYD1qdUNQXTzVVLY
	 ao2DBSnQsQpw8fVt7W5Kjpm3uZPvBefj6onusXe15O+qGrcfvjlo2i8fz1XSViT+Gzrzz
	 iCPeXej+jPF/LB5oqr8LO/AEOlW32/w64P0xmmVpnuZEuLjLuAgcAv+gFcv26erH0p9ED
	 NwZlk0/9VXXy35H3tE9I4n/YIzc6MvBBOyA6wle40AtQHYxfwrlxnBeAOVy0mXQiKbWC6
	 qG2ch235Reg+MW1iHPvAqS3Kn+uxrmsvPsJtsw0Lq521Kr5vMJmIofHQ50S89O1q/qQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.microsoft.com;
	spf=pass smtp.mailfrom=linux.microsoft.com;
	dkim=pass header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b="GZ/liiVN";
	arc=none smtp.remote-ip=13.77.154.182
Received: from linux.microsoft.com (linux.microsoft.com [13.77.154.182])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 443B9606A685
	for <sashiko-reviews@lists.linux.dev>; Thu, 31 Dec 2026 06:37:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 443B9606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=GZ/liiVN
Received: from weh-cvm-dev-vm.y50bckvjo0hefgfnzfztsfttff.phxx.internal.cloudapp.net (unknown [20.169.55.37])
	by linux.microsoft.com (Postfix) with ESMTPSA id 47CE120B7169;
	Wed, 30 Dec 2026 22:37:31 -0800 (PST)
DKIM-Filter: OpenDKIM Filter v2.11.0 linux.microsoft.com 47CE120B7169
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.microsoft.com;
	s=default; t=1798699051;
	bh=TBRmz24ZM/PfFyKWLD1+HZA1sIDVCaJuP2432HrnAUs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=GZ/liiVNRAmior8FoDXpaJUL9AWQekC31sFqTtpRVp6SyhmXJc4tSjhdZHU8Q5O9i
	 5MNEcTbeZdoqMQkcvN4gMHJPqbjeQ1Z0kPTnJ601E7SfmMaQR/k2WLw/BRdYlXqObq
	 v0jMwd/L5YB+gLizaVRl4vpOiECmPZsewH710R0g=
From: Wei Hu <weh@linux.microsoft.com>
To: sashiko-reviews@lists.linux.dev
Cc: linux-hyperv@vger.kernel.org
Subject: Re: [PATCH v9 03/13] mshv: clear SynIC mappings before freeing them
Date: Thu, 31 Dec 2026 06:37:20 +0000
Message-ID: <mshv-snp-v10-reply-p03-weh@linux.microsoft.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <sashiko-outbox-290216@kernel.org>
References: <20261026141512.2987985-1-weh@linux.microsoft.com> <20261228101345.4087506-1-weh@linux.microsoft.com> <20261228101345.4087506-4-weh@linux.microsoft.com> <sashiko-outbox-290216@kernel.org>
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

> - [Low] mshv: spurious Fixes trailer referencing refactor commit
>   5a674ef871fe

Thanks. V10 drops the Fixes tag for 5a674ef871fe; that refactoring
didn't introduce the bug. The other two tags and the code are unchanged.

Wei
