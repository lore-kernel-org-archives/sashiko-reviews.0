Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797374407;
	b=ZsEn6f6K6GV5rCckhVrhfqkcuvbLpnnf0DGRvHDeODbmjDLlMDYEOHIf091hOuXHphyn
	 UzZEvXHfwbZS3Xc74StszSBF5So3Z3JKnfczAN9U+xmUGCSc8lGi8NXn1dj+/7BzNfhT/
	 ptzlr1pNCPYVq/njz/bwY62X2EHv4MTE2kMfGYg53HkOYOh2noBbjPJqMqKGKunFMQpbq
	 ifQKjTatO81iVsL9+YdDMj1AxLrqkIv5/uiuIvnkxvvfh2AIg9o6ZlDhRVxywXAuKnkdF
	 DpHjZZSpQH9IWhSAe+JJUfsyxP/0HfIcTdaVfd03o5FvPqsejZnTwxpkEGV2wl5k5mA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797374407;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=Gjb9zxoLSrAiE3YchhKxgo2sT90AwkYkxO5seW2XXuU=;
	b=GHHcZDqFJ/eWKScDWXi91KdzwIHOGmKs2WF+BcHDlN1fVYOIGkfrfAzF3ebkzgmJMoi1
	 BKJFQOUUfORmXoWxBUotHBjTCxkspIX2HFyPK6yQLzIrd/Z8C96BRBQ/HRti5gl0rwyc8
	 Z9pTIoUlsmVhbpf6FGKkfsSdJBIi8hz3ZMztu7DpIG+N02QdBKtOOGKhwuxEQGFMh/ZhJ
	 Zf1viSi5ujIfbb7o4AEZY/lqcOdLubsoyYXK0B4p4xScVbpb9pk5nDgSP4O0HzcXO+2SF
	 OmQ71gNm5VkUFIOdDoSUt53orvlDY165s/sCra1P3daP9vv3AOQFpP+vOzqMkb/nN9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cCPQd1Zz;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73404606A326
	for <sashiko-reviews@lists.linux.dev>; Tue, 15 Dec 2026 22:40:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73404606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cCPQd1Zz
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bd8154f27bso10562275e9.0
        for <sashiko-reviews@lists.linux.dev>; Tue, 15 Dec 2026 14:40:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797374406; x=1797979206; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Gjb9zxoLSrAiE3YchhKxgo2sT90AwkYkxO5seW2XXuU=;
        b=cCPQd1ZzHRk1e7iV782MxjYRHmc2vOhWXAb8r5c8WjOzi5UKjljuVJFbBusXOLb8hU
         Cu7w8VhgwMhwE8FdbWj1L//GrNkQMZgX03sCCWoX1g1UUvRhZz58yl/ILY8VZJMts5il
         Q4OvVw3DH0STHQNm8s5S8spf+G4ckTfpsEPLkNYnfHX0A0gYEEfDoQ1HdiEm0zvoPGVb
         l35SywxPaePhQGfysnKLuntw8PrznrlV7sIXyBFhVgh7QuhBPRk8dFox6wZJOk5hQnre
         cX32v/ngUJjjavnei2iHtzIIUCDpxmtSUS19gpdy7WkE103AoClhwoo1nHvup+6s5Qph
         3eqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797374406; x=1797979206;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Gjb9zxoLSrAiE3YchhKxgo2sT90AwkYkxO5seW2XXuU=;
        b=lrjPsmddpMZ5+9f32etBhR/JKcCYYPAVED8c6wJRHH7K1vG6rjJfmp5DmSUd8n8efd
         VfNISNoDUSFDlucLvJhumiG+1Fq07/LMIRcKX/y9ylxRqn8T0SYYAXzs16ulkgEFWzdE
         qwZEY77Wi5Fi8JpSxNcJSsQDZEUZq66RTYqZ4wlhI91q+qWewD3demVoAO2zpE1b1D26
         whczxAmmWzbev5aArQIZQw3f9EqrtGxKlqMQEAnGeLKN6zViwDyp4jIN8G1xHACEy7BA
         3lOSsJJjud6EJA28ymNBjJlpKd1nLrmxAIKPibza4+dAn9nFOtYB/PSmzJtpOhwLpx2i
         AEIQ==
X-Gm-Message-State: AB4q+uGsW+w2VPJdXS1UlxTIOyxAqoWSSL+n9+RqTq+K3CnfD542Ka+K
	0kiyYBBlDK3uQ02Rx0rDjeMhvlT2oeUMP/445r/gcLmxA/C0kfLnsZbnfmBNI4p7
X-Gm-Gg: AZFdTZcv4+gfoF7iLx0CRRVGH4fgC6eiTCpDzuaRiZ8jM4rU3j82uLihqbwVTXUrEAQ
	8UwEqlqslLQtwqSW1+WB8vMVw6WGIuh7lugD4+dpPcvVbNutkBXmv32XqVOFpEJWl65+UcxVDMk
	NCrvoiXi58EfGVj4SIzJOmPrGnYQnF2PsH4rjQ6UaJhiWv1RtgqnJnCrsBJ0XM1HN4zRlQKRw9r
	lRFP0arYEqth7FZzBEGSfDUdp8Sa/MRaZ5DVQGvqY6QAtZp+PQicANZL2B3YMzgxAJhN+NjfSfh
	If7V42dobl4hSf2+CBHJizFXks9QIlZZL+Q+AAvJKpBKjZz9js8aC3sFkTbjRukC78DwxZd17cT
	JYROpWCEcXG6MI1WkfOje29v37y446ocY685plElXoocBrevzc0xlnOfimCxG8D0dUh6vrlQe+y
	XU9iXuAsjw17WnCHgbMifShPBAC+tNr9giOnkyvd4/gDXUNPQsZhhTLZDI6XSsWwKSPsAuhwPrf
	HjEwLXaQRqJ3EQKXUWJhR5CTlKXacwaltvwEoDFWTdwh5gaSMuzdYELfjXye6UXFK8l41ajim1e
	ug32Yo3Wpwh9WKND8NPq1fYz0l6Qd4tKrx3Nz5z3guqrsgc5
X-Received: by 2002:a05:600c:414c:b0:4bc:2bfe:978c with SMTP id 5b1f17b1804b1-4bd92d3722amr9914705e9.26.1797374405934;
        Tue, 15 Dec 2026 14:40:05 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:c50d:f66:cf58:3d8d])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfc2144sm73044455e9.8.2026.12.15.14.40.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 14:40:05 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: linux-wireless@vger.kernel.org,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <zajec5@gmail.com>
Subject: Re: [RFC PATCH 12/25] bcma: core: Pulse FGC after reset on d11 rev 128 to 132
Date: Tue, 15 Dec 2026 23:40:04 +0100
Message-ID: <20261215224004.182228-1-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <sashiko-outbox-266729@kernel.org>
References: <20261213113411.2139181-1-wafgo01@gmail.com> <20261213113411.2139181-13-wafgo01@gmail.com> <sashiko-outbox-266729@kernel.org>
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, fixed in v2:

- IOCTL is read back after the FGC write, before the reset is released.

Wadim
